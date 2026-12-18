Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617471;
	b=EKxFdywfSsd00Ts+ekVmae2EQFB8qSsO56S0UqvLnf4hMnlWOalCjiVUxWmM/uc7sTsI
	 7Ha3k8S77sM+2K7yc8zgO1aEU+xzp+DZRmO+zxI/aQlWpZE5Bpk7QFnfuVRrL3WVJfulm
	 EMwOfQ70UDMZuN+ewP5d2DmtwJMKZkRnZexlketA78C64Y/MjfUnidS7lt/cTV7UOBpOY
	 wkdo6Pe5Y+SZiNompMFREEtAuIOSA5ui5U5LkHIX6lnTVECAIL3k09fEbLfukrK3/7alj
	 qlMWfGiNZc1S7DYQlIkzMbFXJwr63KlkSQ60B1/Ct6KFheYChAre1ibC8Ni7Bb46/tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
	b=TPbCii1MiSYAe/0LzGhnBkw6zihcu5RPCo3S5S52w8046OTvELqXdAd1fpTB+Ftr6SyH
	 vU/BPXx8rj+OFDQpPmT+Z/YRM1gviKXrzf/slS7Ejh9EAp6P3vYNQHg3eAot858MyFPWh
	 w0i7ie0Jldl0Bf9vcaa7f5asddkWTw++2N33RCGffNiOd+KNxPy7xsZPA6xKET7wzul4X
	 t25QkF3BvbXGdsXOf3x5g1yORYSFV6vqSEwW1f9NSOKRjal4/Twq2LoeJWEmu0Yt2FpJa
	 XzXS7iWuntVePd5vwgeom8NPVZNE1Vkb/uw3ntHWNaSvMl2fnaoCa3SQvN2VmGlZFmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A723F606A336
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 18:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A723F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1627326e87.1
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 10:11:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797617464; cv=none;
        d=google.com; s=arc-20260327;
        b=FVxbUZ55r9iySObChtlFNSJG1vxwoIuj6/D+qRXsLM3M/BAK199uGYe6C+cDtP4k38
         nr96UfjrXUEjGMouwXKPhVVS8op9Uv7jX9V6e5g6DPcrosqcmmQICTNp54FdxultuJZw
         /6ZK2JevUCZdPb+kXfCom6ylN0gjLZCOlpdhdAYb9vRILJz86ORTkxEjym9Hbt/cp6Bu
         JnCF2g4fw81Uy7AbULdnBD5haLIryG4Sv6Rlq9CGWPCVymNqL24uj85g9XetFaS/Cwu9
         P8zszgz0LuOe6JfG8gcMfbBQErgjCWxyNBjNjlOKT4+vD+2CfkKUC1CHNl6YUTqRCHC2
         bcKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        fh=m/ymb1vTCdF6wMX6vcetOkVp7oj1YE2qCqxMX1NNvjk=;
        b=RcMAOF5eU4/CY6iTsn7Rkyd7pJsl99PJxVl6Cse7ykwazzXPG/CrcNg3aFkXhETjuc
         Yiwux8JwYj4CpdwEb1tuLGo4EAgynj+tKFPEp+7Or80pCGHORdoytjBMx1zXCC7OE0N3
         o0MLcc8ZgdZva93hMUt+HQU57jzukXqGBnaKhg4Tju1RRsQePQc/fQ0nh+/k85BptXYV
         rK01QvXWirQkAyKw/U/wAHI2fz9brIynmDnzE8QbxhYRaS0u83ITSSPho/LTY073H6Dz
         S5QaCCD3GeI1WMc4VB6O+Y30bmBC/DOp9aGZq4mVqu9ZvsXkHfbvT4IlJyQjM3jQJe+i
         vYfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797617464; x=1798222264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=a54mOCL40CMb7juMpuxsH0jbf+p7rnuE0D/bqJIfo/WfCHmAoH9SHyqopPaTtJVfrJ
         /MoVS+R25O4ZKX0tRF01Q84Xd5Lr486mQB260MOjsybZ/k2SBAyAc2DoOzyFxLSaVdTw
         QWYFpSMF/K9tAJOIp+GvYoI5P2TZmmrqAmRsCnUPyg7BGwFyVQOH3+tjMBvNoeed0eg8
         +kyj1vrt7wZuaPw6yRTH6kR9lM9C+j+Jqdk9Hsdpactloi8ZxtNRsLUl4QphgoSUzgJK
         BmYXnRT+LxYPuXr2/WmI+ShYvlXqjaqoOmdOgJIlg3Rug8QoVe3vDucyNaOZves5R2oB
         UnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617464; x=1798222264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=JAneEUgJrQAQeBGAztt+1KWCyJskIAkazbi5n2TVXffKue5Gr7CrSw4vaPG4h2AhQK
         JARSXdiuyI64KUzwMdaCD3ziRV2g4KBjAJjoSqICVWMm8l0nBUDvkAy+gbYgvcBXhYFT
         azT8nVPjbPWEW9+RPSq5RZac3ofeLPX5xY4mj/sxHRXXj8h/RQDSX6COuk+r51FYWBM1
         cJOZ7yErStMmdMt4fmC+A3WgLKbhveYNjsrYvRWm8Sv9AenKaLGinK3FTuzO98Z+ghkO
         rAb7CM/pmyE1XML07ZWk5cCE2pwqofTckGSO+xhqASAIxef+WzFb/YSyak1F/Qz6BSnk
         W0yA==
X-Forwarded-Encrypted: i=1; AL+hErEeXvWll9rvqd0Bkb23mU8ml72GvaOXDyMrUI87H5uI7W+vaIm+JzSMXVf5AufV3UifFzrFBEccUB41IWcvFvSrCFF75zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqUqcgQO2Q4bkFp6PUhEdktQ1oZze2yHGDREwmdOJYw7DOfqEx
	trGdL8zbV3T8JYcptY8cZddYxOkBcBlQbXSAwLQLM3EfmzbJZiKgmMD/2bYEfWrDBZk/iCoSe+n
	sI56fm/5fDM8dK5m1YlPAiiuN0ONeqeX63x0YgtPu
X-Gm-Gg: AZFdTZdAC/x/6YIHqZH8uMsws0oVbf2mPgAqMGs07XvMP6qOzwGk9EpIwQ5NHDMWpQm
	Nei3vcBwgy+cLGixjv4OgDCELBJr6938kzZa+HhB9wMYIL+eF3K7nor6vJmVLB9Kz1JYDlNz7r8
	NJ6I5CDsSNDJHsNRicjE6k1vj8NOfu24EbfeNNmpXRxf3NJ9+oT7AnnK0zaM+6Q1EGSRVyGuNG8
	88xBjsUmXVZi6HtpID6ev/Qb8wvRWCedhociLFEIRi3nlyFA2moR39q/pxbjOkT1qsFabKMRGHi
	GcI3J6DRK4LvKReNkZGK3jn32M02u0cAQfCUs7k3SFpWQjlgkzGmuO1Yq7tGyDsTLsJ767zPY2/
	tg0SEB0yUdTbVzbWB7mlwOZ2Qj/yVszFXGrQxf7rvoStifOWU33AQpyL8
X-Received: by 2002:a05:6512:65dc:20b0:5c3:b41c:dbdc with SMTP id
 2adb3069b0e04-5c55aef5cd6mr1405640e87.17.1797617463787; Fri, 18 Dec 2026
 10:11:03 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
In-Reply-To: <1797613639.94342a57146408d7@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 10:10:51 -0800
X-Gm-Features: Aa3M54phYbgC_XV8kvwHnpgMdhO1iN39LHQ1Wjmxa7nRzzptm7g2pBqcb4QKuaE
Message-ID: <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 9:26=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> On Fri, Dec 18, 2026 at 08:16:21AM -0800, Andy Lutomirski wrote:
> > It's useful because people want to run entire host systems with nnp
> > set but still run non-nnp containers on them.  That needs an escape
> > hatch.
>
> I'd really like to do this without an escape hatch. What I like most
> about NNP is that it's easy to reason about for mere mortals: once it's
> set, neither the task nor anything it ever starts can gain privileges by
> exec. Nobody has to know about user namespaces or LSMs to understand
> that. It's also what we've documented since v3.5 ("cannot be unset"), and
> others build on it. systemd.exec(5) calls it "the simplest and most
> effective way to ensure that a process and its children can never elevate
> privileges again". With CLONE_CLEAR_NNP, all of that gets an "unless",
> and I really don't like it.
>

I do have mixed feelings about it.  OTOH, loosening the rule a bit
might help with adoption, which is a good thing.

> So CLONE_CLEAR_NNP isn't even enough here. Docker and Kubernetes don't
> use user namespaces unless they're asked to, and "docker exec" would need
> a way to clear NNP in setns(), too.

True.

But giving Docker and Kubernetes an escape hatch where the whole host
*except the container manager* has NNP set seems even worse than my
patches...

Would it really kill Docker and Kubernetes to get with the program and
start using userns?  Could we find a different solution?

>
> What's left is rootless containers, since the user's session has NNP. But
> setuid programs only matter there if more than one UID is mapped, and
> newuidmap can't do that with NNP, because it gains its own privileges by
> exec. So the session has to ask a service for the UIDs anyway, such as
> systemd-nsresourced,

True.

> and a service can start the container, too. In the
> test, a small socket-activated one did that: it takes the UID from
> SO_PEERCRED, creates the user namespace, and starts the container in it.

But that requires a sort of outrageous refactoring of the whole
architecture.  I think it's entirely reasonable for a container
manager to delegate the uid mapping to a service.  I think it's not
especially reasonable to delegate the actual creation of the container
to a service.

I wonder if there's a middle ground.  Some ideas:

1. Have nnp-light, which is like nnp except with an escape hatch like
in my patches.  (And maybe this doesn't even need LSM hooks.)

2. Add CAP_CLEAR_NNP_USERNS or something like that, and require that
anyone who wants this feature propagate it to their process that
starts the container.  I don't really like this.

3. Have an actual nice daemon-based escape hatch.  I'm not quite sure
how to structure it, but I can imagine a daemon (with nnp clear)
issuing a token that can be redeemed within the same userns to,
depending on token type, either clear nnp or to create a userns with
nnp cleared.

But I'm still not convinced that my patch, with the smack issue fixed,
is actually a problem.

>
> If it turns out that we must have the flag, then Smack is
> still missing.  It also refuses to change labels on exec with NNP
> (smack_bprm_creds_for_exec()), but only AppArmor and SELinux have the new
> hook. With your patches, a task labeled "Sandbox" that runs a program
> with SMACK64EXEC "Service" gets -EPERM with NNP, but runs as "Service"
> after CLONE_CLEAR_NNP.

Indeed, good catch.
