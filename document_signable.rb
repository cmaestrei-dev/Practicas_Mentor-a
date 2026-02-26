# 🛠️ Ejercicio A: Caso Práctico - Arquitectura de Firmas Digitales

# Escenario: En Buk, necesitamos implementar una funcionalidad para que los trabajadores firmen sus contratos digitalmente. Tenemos dos modelos que representan trabajadores, pero tienen bases lógicas muy distintas y heredan de diferentes lugares por razones de base de datos: InternalEmployee y ExternalContractor. Ambos necesitan el mismo método sign_document(document_id) y un callback que registre en el log cuándo se firmó.

# Tu Tarea:

#     Escribe el esquema de código en Ruby utilizando un Módulo (ActiveSupport::Concern) llamado DocumentSignable que contenga el método y un callback simulado.

#     Muestra cómo lo integrarías en las clases InternalEmployee y ExternalContractor.

#     Justifica brevemente: ¿Por qué en este escenario corporativo elegimos usar un Módulo en lugar de crear una clase padre Worker de la cual hereden ambos?

# 🎤 Ejercicio B: Desafío Técnico - El Bug del Cálculo de Bonos

# Escenario: Eres el revisor en un Pull Request de otro desarrollador Junior. Escribió el siguiente código para un proceso nocturno que evalúa y otorga bonos de desempeño a miles de colaboradores.


#Respuesta ejercicio A:
# app/models/concerns/document_signable.rb 
module DocumentSignable
  extend ActiveSupport::Concern

  def sign_document(document_id)
    ---
    log_document_creation
  end

  private

  def log_document_creation
    Rails.logger.info "Document #{self.id} created by #{self.created_by}"
  end
end

--------------------  
# app/models/internal_employee.rb 
class InternalEmployee < ApplicationRecord   
  include DocumentSignable      
  # Lógica específica de empleados internos 

end  
  
# app/models/external_contractor.rb 
class ExternalContractor < ApplicationRecord   
  include DocumentSignable     
  # Lógica específica de contratistas externos 

end

#Justificación: Esta opción es la más adecuada porque a diferencia de usar una clase padre Worker esta nos da mayor flexibilidad y escalabilidad.

#Respuesta ejercicio B:

#1. Cuando employee.has_warnings? sea verdadero se retorna false y debido a la naturaleza del Proc se rompe automaticamente el ciclo.

#2.
def assign_mass_bonuses(employees)
  # Valida que el empleado no tenga amonestaciones
  bonus_validator = -> employee do
    return false if employee.has_warnings?
    true
  end

  employees.each do |emp|
    if bonus_validator.call(emp)
      emp.add_bonus_to_payroll!
    end
  end
  
  puts "Proceso de bonos finalizado para todos los empleados."
end