package polli.smart;


public class PolliSmart {

    static boolean dispensadorComida = false;
    static boolean dispensadorAgua = false;
    static int tiempoAlimentacion = 10;
    static int nivelAgua = 100;

    public static void main(String[] args) {

        System.out.println("================================");
        System.out.println("       SISTEMA POLLI SMART");
        System.out.println("================================");

        System.out.println("Tiempo de alimentacion: "
                + tiempoAlimentacion + " segundos");

        dispensarComida();
        revisarAgua();

        System.out.println("\nSistema finalizado.");
    }

    public static void dispensarComida() {
        dispensadorComida = true;

        System.out.println("\nActivando dispensador de comida...");
        System.out.println("La tapa del dispensador se abre.");
        System.out.println("Suministrando alimento durante 7 segundos.");

        dispensadorComida = false;

        System.out.println("Dispensador de comida cerrado.");
    }

    public static void revisarAgua() {
        System.out.println("\nRevisando nivel de agua...");

        if (nivelAgua <= 20) {
            dispensadorAgua = true;
            System.out.println("Nivel de agua bajo.");
            System.out.println("Activando bomba de agua.");
        } else {
            dispensadorAgua = false;
            System.out.println("Nivel de agua suficiente.");
            System.out.println("Bomba de agua apagada.");
        }
    }
}