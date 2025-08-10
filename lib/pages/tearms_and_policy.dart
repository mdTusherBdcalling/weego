import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/widgets/common_widgets.dart';

class TermsAndPrivacyPage extends StatefulWidget {
  const TermsAndPrivacyPage({super.key});

  @override
  State<TermsAndPrivacyPage> createState() => _TermsAndPrivacyPageState();
}

class _TermsAndPrivacyPageState extends State<TermsAndPrivacyPage> {
  bool acceptedTerms = false;
  bool acceptedPrivacy = false;
  bool acceptedMarketing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
  
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 50,),
              CommonImage(imagePath: "assest/image/Logo.png",isAsset: true,),
              SizedBox(height: 16,),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.boarderButtonLight,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    commonText(
                      'Términos y condiciones'.tr,
                      size: 20,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      'Última actualización: 01 de agosto de 2025'.tr,
                      size: 12,
                      
                    ),
                    const SizedBox(height: 12),
                    commonText(
                      'Bienvenido a Weego, una plataforma que conecta personas que ofrecen servicios con personas que los necesitan. Al utilizar nuestra aplicación, aceptas los siguientes términos:'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '1. Uso de la Plataforma'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Los usuarios deben ser mayores de 18 años.\n'
                      '• Los prestadores de servicio deben completar su perfil y pasar por un proceso de verificación para ofrecer servicios.\n'
                      '• El contratante es responsable de verificar la calidad del trabajo recibido.'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '2. Responsabilidades'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Weego actúa únicamente como intermediario entre prestadores y contratantes.\n'
                      '• No nos hacemos responsables por daños, incumplimientos o acuerdos privados entre partes.'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '3. Pagos y Comisiones'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Los pagos se procesan a través de pasarelas seguras.\n'
                      '• Weego retiene una comisión por cada servicio completado.'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '4. Suspensión de cuentas'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Nos reservamos el derecho de suspender o cancelar cuentas que violen nuestros términos o realicen actividades fraudulentas.'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '5. Cambios en los términos'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Estos términos pueden actualizarse en cualquier momento. Te notificaremos a través de la app o por correo electrónico.'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 16),
                    commonText(
                      'Política de Privacidad'.tr,
                      size: 20,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      'Última actualización: 01 de agosto de 2025'.tr,
                      size: 12,
                      color: Colors.green.shade200,
                    ),
                    const SizedBox(height: 12),
                    commonText(
                      'En Weego, tu privacidad es nuestra prioridad. A continuación, te explicamos cómo recopilamos, usamos y protegemos tu información:'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '1. Datos que recopilamos'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Nombre completo, dirección, número telefónico y correo electrónico.\n'
                      '• Datos de ubicación (para mejorar la coincidencia de servicios).\n'
                      '• Imágenes, valoraciones y descripciones de servicios.'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '2. Uso de la información'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Para mostrar tu perfil a otros usuarios.\n'
                      '• Para procesar pagos y gestionar la comunicación dentro de la app.\n'
                      '• Para fines analíticos y mejora del servicio.'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '3. Protección de la información'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Aplicamos protocolos de seguridad y cifrado para proteger tus datos.\n'
                      '• No compartimos tu información con terceros sin tu consentimiento, salvo requerimiento legal.'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '4. Derechos del usuario'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Puedes editar o eliminar tu información desde la configuración de tu cuenta.\n'
                      '• Puedes solicitar la eliminación total de tus datos escribiendo a privacidad@weego.app.'.tr,
                      size: 14,
                      
                    ),
                    const SizedBox(height: 8),
                    commonText(
                      '5. Cookies y tecnologías similares'.tr,
                      size: 16,
                      fontWeight: FontWeight.bold,
                      
                    ),
                    commonText(
                      '• Usamos cookies y herramientas de seguimiento para mejorar la experiencia del usuario (solo en versión web).'.tr,
                      size: 14,
                      
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              commonCheckbox(
                value: acceptedTerms,
                onChanged: (value) => setState(() => acceptedTerms = value ?? false),
                
                 label: 'He leído y acepto los Términos y Condiciones de uso.'.tr,
                  
                
                
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: commonCheckbox(
                  value: acceptedPrivacy,
                  onChanged: (value) => setState(() => acceptedPrivacy = value ?? false),
                  
                  label:   'He leído y acepto la Política de privacidad.'.tr,
                  
                  
                ),
              ),
              commonCheckbox(
                value: acceptedMarketing,
                onChanged: (value) => setState(() => acceptedMarketing = value ?? false),
                
                label:'Acepto recibir noticias, promociones o actualizaciones por correo electrónico o notificaciones.'.tr,
                
                
              ),
              const SizedBox(height: 16),
              commonButton(
                'Continue'.tr,
                width: 120,height: 40,
                onTap: (acceptedTerms && acceptedPrivacy)
                    ? () {
                        // TODO: Continue action
                      }
                    : null,
              ),
              SizedBox(height: 40,)
            ],
          ),
        ),
      ),
    );
  }
}
