import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = { title: "Foundly — Lost & Found, together", description: "A thoughtful campus lost and found space. Report missing belongings, discover found items, and help things find their way home." };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="en"><body>{children}</body></html>; }
