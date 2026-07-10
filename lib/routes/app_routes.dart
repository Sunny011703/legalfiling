import 'package:go_router/go_router.dart';
import 'package:legalfiling/features/auth/view/login_screen.dart';
import 'package:legalfiling/features/auth/view/register_screen.dart';
import 'package:legalfiling/features/bills/view/bills_screen.dart';
import 'package:legalfiling/features/bills/view/create_invoice_screen.dart';
import 'package:legalfiling/features/companies/view/create_company_screen.dart';
import 'package:legalfiling/features/generate_bill/view/add_item_screen.dart';
import 'package:legalfiling/features/billing/view/billing_details_screen.dart';
import 'package:legalfiling/features/offline_screen/invoice_template/generate_bill_screen.dart';
import 'package:legalfiling/features/home/view/login_with_main_home_screen.dart';
import 'package:legalfiling/features/catalog/view/add_new_catalogs_screen.dart';
import 'package:legalfiling/features/product/view/add_new_product_screen.dart';
import 'package:legalfiling/features/billing/view/billing_screen.dart';
import 'package:legalfiling/features/catalog/view/catalogs_screen.dart';
import 'package:legalfiling/features/companies/view/companies_screen.dart';
import 'package:legalfiling/features/product/view/product_screen.dart';
import 'package:legalfiling/features/offline_screen/home/view/home_screen.dart';
import 'package:legalfiling/features/offline_screen/invoice_template/invoice_template_screen.dart';
import 'package:legalfiling/features/profile/view/profile_screen.dart';
import 'package:legalfiling/features/splash/view/splash_screen.dart';
import 'package:legalfiling/routes/route_names.dart';

class AppRoutes {

  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,

    routes: [
      GoRoute(path: RouteNames.splash, builder: (context, state) => const SplashScreen()),
      GoRoute(path: RouteNames.login, builder: (context, state) => const LoginScreen()),
      GoRoute(path: RouteNames.register, builder: (context, state) => const RegisterScreen()),
      GoRoute(path: RouteNames.home, builder: (context, state) => const HomeScreen()),
      GoRoute(path: RouteNames.generateBill, builder: (context, state) => const GenerateBillScreen()),
      GoRoute(
        path: RouteNames.billDetails,
        builder: (context, state) {
          final billingId = state.uri.queryParameters['billingId'];
          return BillingDetailsScreen(billingId: billingId ?? "");
        },
      ),
      GoRoute(path: RouteNames.addItem, builder: (context, state) => const AddItemScreen()),
      GoRoute(path: RouteNames.invoiceTemplate, builder: (context, state) => const InvoiceTemplateScreen()),
      GoRoute(path: RouteNames.mainHome, builder: (context, state) => const LoginWithMainHomeScreen()),
      GoRoute(path: RouteNames.companies, builder: (context, state) => const CompaniesScreen()),
      GoRoute(
        path: '${RouteNames.newCompany}/:companyId',
        name: RouteNames.newCompany,
        builder: (context, state) {
          final companyId = state.pathParameters['companyId'];
          return CreateCompanyScreen(companyId: companyId ?? "");
        },
      ),
      GoRoute(path: RouteNames.billing, builder: (context, state) => const BillingScreen()),
      GoRoute(path: RouteNames.products, builder: (context, state) => const ProductScreen()),
      GoRoute(path: RouteNames.newProducts, builder: (context, state) => const AddNewProductScreen()),
      GoRoute(path: RouteNames.catalogs, builder: (context, state) => const CatalogsScreen()),
      GoRoute(path: RouteNames.newCatalog, builder: (context, state) => const AddNewCatalogsScreen()),
      GoRoute(path: RouteNames.bills, builder: (context, state) => const BillsScreen()),
      GoRoute(path: RouteNames.createInvoice, builder: (context, state) => const CreateInvoiceScreen()),
      GoRoute(path: RouteNames.profile, builder: (context, state) => const ProfileScreen()),

    ],
  );
}