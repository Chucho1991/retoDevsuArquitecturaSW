workspace "Modelo C4 - Arquitectura Core Bancario" "Modelo C4 sobre arquitectura de software de implemntación de Sistema Bancario en Línea" {

  !identifiers hierarchical

  model {

    cliente = person "Cliente Bancario" "Un cliente del banco con una o más cuentas bancarias personales." {
      tags "Element,Person,Customer"
    }

    sitemaCoreBancario = softwareSystem "Sistema Core Bancario" "Almacena toda la información principal del banco sobre clientes, cuentas, transacciones, etc." {
      tags "Element1,Software System,Existing System"      

      app = container "Capa aplicación" "Proporciona toda la información principal del banco sobre clientes, cuentas, transacciones" "Core Interno" {
        tags "Element1,Container,App"
      }

      database = container "Base de Datos" "Almacena información." "Esquema de Base de Datos Relacional" {
        tags "Element1,Container,Database"
      }

    }

    sitemaInformacionClientes = softwareSystem "Sistema Información Clientes" "Almacena toda la información personal de clientes" {
      tags "Element2,Software System,Existing System"

      app = container "Capa aplicación" "Proporciona toda la información personal de clientes" "Core Interno" {
        tags "Element2,Container,App"
      }

      database = container "Base de Datos" "Almacena información." "Esquema de Base de Datos Relacional" {
        tags "Element2,Container,Database"
      }
    }

    reconocimientoFacial = softwareSystem "Sistema Reconocimiento Facial" "Gestiona la validación de identidad de clientes mediante biometría facial." {
      tags "Element4,Software System,Existing System"

      bioApi = container "API Biométrica" "Recibe solicitudes de validación facial desde Banca en Línea." "REST API" {
        tags "Element4,Container,API"
      }

      engine = container "Motor de Comparación Facial" "Procesa imágenes y compara con documentos oficiales." "AI/ML Engine" {
        tags "Element4,Container"
      }

      liveness = container "Detector de Vida (Liveness)" "Verifica que el rostro sea de una persona real y no una foto/video."  "Anti-Spoofing AI" {
        tags "Element4,Container"
      }

      bioDB = container "Base Biométrica" "Almacena plantillas biométricas cifradas." "Encrypted Biometric DB" {
        tags "Element4,Container,Database"
      }
    }

    email = softwareSystem "Sistema de Notificación" "Envía correos electrónicos, SMS y mensajes vía WhatsApp a los usuarios." {
      tags "Element3,Software System,"

      email_sys_1 = container "Amazon Web Services Simple Email Service" "Envía correos electrónicos a los usuarios." {
        tags "Element3,Container,External"

        email_api = component "Email API" "Recibe solicitudes de envío de correos desde sistemas internos." "REST API" {
          tags "Element3,Container"
        }

        template_engine = component "Motor de Plantillas Email" "Genera correos usando plantillas con variables." "Template Engine"{
          tags "Element3,Container"
        }
        
        email_sender = component "Email Sender" "Envía correos a través de AWS SES." "AWS SES SDK"{
          tags "Element3,Container"
        }
        
        audit_logger = component "Auditoría de Envíos" "Registra trazabilidad de correos enviados." "Logging Service"{
          tags "Element3,Container"
        }
      }

      email_sys_2 = container "Servicio de Notificación Push" "Envía SMS y mensajes vía WhatsApp." {
        tags "Element3,Container,External"

        notification_api = component "Notification API" "Recibe solicitudes de notificación desde el core bancario." "REST API"
        
        orchestrator = component "Orquestador de Notificaciones" "Decide canal (SMS o WhatsApp), aplica reglas de prioridad y consentimiento." "Business Service" {
          tags "Element3,Container"
        }        

        consent_manager = component "Gestor de Consentimiento" "Verifica si el usuario autorizó SMS o WhatsApp." "Policy Service" {
          tags "Element3,Container"
        }
        
        template_engine_push = component "Motor de Plantillas Push" "Genera mensajes usando plantillas aprobadas." "Template Engine" {
          tags "Element3,Container"
        }
        
        sms_adapter = component "Adaptador SMS" "Envía mensajes SMS mediante proveedor externo." "Twilio/Infobip/Vonage API" {
          tags "Element3,Container"
        }
        
        whatsapp_adapter = component "Adaptador WhatsApp" "Envía mensajes WhatsApp usando plantillas aprobadas." "WhatsApp Business API" {
          tags "Element3,Container"
        }
        
        queue = component "Cola de Mensajes" "Gestiona envíos asincrónicos, reintentos y prioridades." "Kafka/RabbitMQ/SQS" {
          tags "Element3,Container"
        }
        
        audit_logger_push = component "Auditoría de Mensajes" "Registra envíos, estados y fallos de notificaciones." "Logging Service" {
          tags "Element3,Container"
        }
      }
    }

    sistemaBancaLinea = softwareSystem "Sistema de Banca en Línea" "Permite a los clientes ver información de sus cuentas bancarias y realizar pagos." {
      tags "Element,Software System"

      spa = container "Aplicación de Página Única (SPA)" "Proporciona toda la funcionalidad de banca en línea a los clientes a través del navegador web." "Angular" {
        tags "Element,Container,Web Browser"
      }

      mobileApp = container "Aplicación Móvil" "Proporciona un subconjunto limitado de la funcionalidad de banca en línea en dispositivos móviles." "Kotlin" {
        tags "Element,Container,Mobile App"
      }

      database = container "Base de Datos" "Almacena información de registro de usuarios, credenciales cifradas, registros de acceso, etc." "Esquema de Base de Datos Relacional" {
        tags "Element,Container,Database"
      }

      backEnd = container "Aplicación API" "Proporciona la funcionalidad de banca en línea mediante una API JSON/HTTPS." "Java y Spring MVC" {
        tags "Element,Container,API"

        login = component "API Login" "Permite a los usuarios iniciar sesión en el sistema de banca en línea." "Controlador REST Spring MVC" {
          tags "Element,Component"
        }

        cuentas = component "API Cuentas Bancarias" "Proporciona a los clientes un resumen de sus cuentas bancarias." "Controlador REST Spring MVC" {
          tags "Element,Component"
        }
        
        seguridadComponent = component "API Gateway" "Punto de entrada seguro: OAuth2/OIDC" "Oauth2.0/Spring Bean" {
          tags "Element,Component"
        }

        bddComponent = component "Componente de Base de Datos" "Proporciona acceso a la base de datos." "Bean de Spring" {
          tags "Element,Component"
        }
      }
    }

    cliente -> sistemaBancaLinea "Consulta saldos y realiza pagos usando" "Apps"
    email -> cliente "Envía correos a"  "email"
    sistemaBancaLinea -> sitemaCoreBancario "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea -> reconocimientoFacial "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea -> sitemaInformacionClientes "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea -> email "Realiza llamadas API a" "JSON/HTTPS"

    sistemaBancaLinea -> sitemaCoreBancario.app  "Realiza llamadas API a" "JSON/HTTPS"
    sitemaCoreBancario.app -> sitemaCoreBancario.database "Lee/Escribe datos" "JDBC/Oracle Net"
    //sitemaCoreBancario.database -> sitemaCoreBancario.app "Envia información usando" "Oracle Protocol"

    sistemaBancaLinea -> sitemaInformacionClientes.app  "Realiza llamadas API a" "JSON/HTTPS"
    sitemaInformacionClientes.app -> sitemaInformacionClientes.database "Lee/Escribe datos" "JDBC/Oracle Net"
    //sitemaInformacionClientes.database -> sitemaInformacionClientes.app "Envia información usando" "Oracle Protocol"

    sistemaBancaLinea -> email.email_sys_1  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea -> email.email_sys_2  "Realiza llamadas API a" "JSON/HTTPS"
    email.email_sys_1  -> cliente "Envía correos a" "email"
    email.email_sys_2 -> cliente "Envía correos a" "SMS/WhatsApp"    
    sistemaBancaLinea -> email.email_sys_1.email_api "Solicita envío de correos"
    sistemaBancaLinea -> email.email_sys_2.notification_api "Solicita envío de SMS/WhatsApp"
    email.email_sys_1.email_api -> email.email_sys_1.template_engine "Solicita generación de contenido"
    email.email_sys_1.template_engine -> email.email_sys_1.email_sender "Entrega correo formateado"
    email.email_sys_1.email_sender -> email.email_sys_1.audit_logger "Registra envío"
    email.email_sys_2.notification_api -> email.email_sys_2.orchestrator "Orquesta la notificación"
    email.email_sys_2.orchestrator -> email.email_sys_2.consent_manager "Valida consentimiento"
    email.email_sys_2.orchestrator -> email.email_sys_2.template_engine_push "Solicita plantilla"
    email.email_sys_2.template_engine_push -> email.email_sys_2.queue "Publica mensaje"
    email.email_sys_2.queue -> email.email_sys_2.sms_adapter "Envía SMS"
    email.email_sys_2.queue -> email.email_sys_2.whatsapp_adapter "Envía WhatsApp"
    email.email_sys_2.sms_adapter -> email.email_sys_2.audit_logger_push "Registra resultado"
    email.email_sys_2.whatsapp_adapter -> email.email_sys_2.audit_logger_push "Registra resultado"
    email.email_sys_2.sms_adapter -> cliente "Envía SMS"
    email.email_sys_2.whatsapp_adapter -> cliente "Envía WhatsApp"
    email.email_sys_1.email_sender  -> cliente "Envía correos a" "email"

    cliente -> sistemaBancaLinea.spa "Consulta saldos y realiza pagos usando" "JSON/HTTPS"
    cliente -> sistemaBancaLinea.mobileApp "Carga la interfaz desde" "JSON/HTTPS"
    sistemaBancaLinea.spa -> sistemaBancaLinea.backEnd "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.mobileApp -> sistemaBancaLinea.backEnd "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd -> sistemaBancaLinea.database "Lee/Escribe datos" "JDBC/Oracle Net"
    //sistemaBancaLinea.database -> sistemaBancaLinea.backEnd "Envia información usando" "Oracle Protocol"
    sistemaBancaLinea.backEnd -> email.email_sys_1  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd -> email.email_sys_2  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd -> sitemaCoreBancario.app  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd -> sitemaInformacionClientes.app  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd -> reconocimientoFacial  "Realiza llamadas API a" "JSON/HTTPS"
    
    sistemaBancaLinea.spa -> sistemaBancaLinea.backEnd.seguridadComponent "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.mobileApp -> sistemaBancaLinea.backEnd.seguridadComponent "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.seguridadComponent -> sistemaBancaLinea.backEnd.login "Envía petición usando" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.seguridadComponent -> sistemaBancaLinea.backEnd.cuentas "Envía petición usando" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.seguridadComponent -> email.email_sys_1  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.seguridadComponent -> email.email_sys_2  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.seguridadComponent -> sitemaCoreBancario.app  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.seguridadComponent -> sitemaInformacionClientes.app  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.seguridadComponent -> reconocimientoFacial  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.login -> sitemaCoreBancario.app  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.login -> sitemaInformacionClientes.app  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.cuentas -> sitemaCoreBancario.app  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.cuentas -> sitemaInformacionClientes.app  "Realiza llamadas API a" "JSON/HTTPS"
    sistemaBancaLinea.backEnd.login -> sistemaBancaLinea.backEnd.bddComponent "Lee/Guarda información usando" "Rabbit Queue/Kafka"
    sistemaBancaLinea.backEnd.cuentas -> sistemaBancaLinea.backEnd.bddComponent "Lee/Guarda información usando" "Rabbit Queue/Kafka"
    sistemaBancaLinea.backEnd.bddComponent -> sistemaBancaLinea.database "Lee/Escribe datos" "JDBC/Oracle Net"
    //sistemaBancaLinea.database -> sistemaBancaLinea.backEnd.bddComponent "Envia información usando" "Oracle Protocol"

    sistemaBancaLinea.backEnd -> reconocimientoFacial.bioApi "Solicita validación de identidad" "JSON/HTTPS"
    reconocimientoFacial.bioApi -> reconocimientoFacial.liveness "Verifica prueba de vida" "Imagen/Video"
    reconocimientoFacial.liveness -> reconocimientoFacial.engine "Autoriza comparación facial" "Evento interno"
    reconocimientoFacial.engine -> reconocimientoFacial.bioDB "Consulta plantilla biométrica" "Encrypted Query"
    reconocimientoFacial.engine -> reconocimientoFacial.bioApi "Devuelve resultado (válido/no válido)" "JSON"
    reconocimientoFacial.bioApi -> sistemaBancaLinea.backEnd "Retorna veredicto biométrico" "JSON/HTTPS"
  }

  views {
    systemContext sistemaBancaLinea "Diagrama_Contexto_del_Sistema" {
      include *
      autolayout tb
    }

    container sistemaBancaLinea "Contenedor_Sistema_en_Linea" {
      include *
      autolayout lr
    }
    
    container sitemaCoreBancario "Contenedor_Core_Bancario" {
      include *
      autolayout lr
    }
    
    container sitemaInformacionClientes "Contenedor_Informacion_Clientes" {
      include *
      autolayout lr
    }
    
    container email "Contenedor_Correo" {
      include *
      autolayout lr
    }

    container reconocimientoFacial "Contenedor_Reconocimento_Facial" {
      include *
      autolayout tb
    }

    component sistemaBancaLinea.backEnd "Componente_BackEnd" {
      include *
      autolayout tb
    }

    component email.email_sys_1 "Componente_Notificacion_Correo" {
      include *
      autolayout tb
    }

    component email.email_sys_2 "Componente_Notificacion_Push" {
      include *
      autolayout tb
    }

    styles {
      element "Element" {
        color #0773af
        stroke #0773af
        strokeWidth 7
        shape roundedbox
      }

      element "Element1" {
        color #46B605
        stroke #0BA840
        strokeWidth 7
        shape roundedbox
      }

      element "Element2" {
        color #AAB605
        stroke #647409
        strokeWidth 7
        shape roundedbox
      }

      element "Element3" {
        color #D4780E
        stroke #E6A326
        strokeWidth 7
        shape roundedbox
      }

      element "Element4" {
        color #B6050E
        stroke #740909
        strokeWidth 7
        shape roundedbox
      }
      element "Person" {
        shape person
      }

      element "Database" {
        shape cylinder
      }

      relationship "Relationship" {
        thickness 4
      }
    }
  }
}