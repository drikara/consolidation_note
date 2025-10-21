"use client";

import { signUp } from "@/lib/auth-client";
import { useState } from "react";
import { useRouter } from "next/navigation";

export default function SignupPage() {
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");
  const router = useRouter();

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError("");
    
    await signUp.email({
      email,
      password,
      name,
    }, {
      onSuccess: () => {
        router.push("/dashboard");
      },
      onError: (ctx) => {
        setError(ctx.error.message || "Erreur d'inscription");
      },
    });
  };

  return (
    <div className="flex min-h-screen items-center justify-center">
      <form onSubmit={handleSubmit} className="w-full max-w-md space-y-4 p-8">
        <h1 className="text-2xl font-bold">Inscription</h1>
        
        {error && <p className="text-red-500">{error}</p>}
        
        <input
          type="text"
          value={name}
          onChange={(e) => setName(e.target.value)}
          placeholder="Nom complet"
          className="w-full rounded border p-2"
          required
        />
        
        <input
          type="email"
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          placeholder="Email"
          className="w-full rounded border p-2"
          required
        />
        
        <input
          type="password"
          value={password}
          onChange={(e) => setPassword(e.target.value)}
          placeholder="Mot de passe"
          className="w-full rounded border p-2"
          required
        />
        
        <button 
          type="submit"
          className="w-full rounded bg-orange-500 p-2 text-white hover:bg-orange-600 cursor-pointer"
        >
          S'inscrire
        </button>
        
        <p className="text-center">
          Déjà un compte ? <a href="/login" className="text-blue-500 cursor-pointer">Se connecter</a>
        </p>
      </form>
    </div>
  );
}