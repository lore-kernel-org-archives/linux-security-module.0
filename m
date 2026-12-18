Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797610596;
	b=Thea7vIc1MuRrAsrpm2ou01DnfE0/0WZMX65gYqNM9yjoIEXLuPjB0NEMJ/IjMuOWnV2
	 OuBe69DGr2DxAJ+SzTwiUUJ4hQ36QxEJQPE/3zBFam1xup5oCvpAWyTVtZuWW8/H4nsF+
	 JCWzN3hLX17ZhWaZgL0Tny4NJmTrmpbh+pif6uBjEkVFf21S64yqwXRc17W+ODi4ULXMJ
	 CyFSoi3Pn9Lm2BzoIKVsCIq3ELIo3w1x4NijWE4fK3ySiodE3scOrM9sYxlkeY7e/zr7S
	 H1Hc9wNXfIJDOwv5e2bwlTm/rFtuBqE+PZ5OZlgWtgnreR8vX6H93b+3WEzzV1Axoxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
	b=j46R1QlxCtbfsto/llbU3y3PdxnvSB/L8GAEI3slenSuIloDILjMsnfy7IQ8eKcCZCkU
	 GWF26toV5DPYTUMJZTnTuVyzV6e8daYZToQe29uZgHjUajdozsIGDG+xWWUe9452ZfQCT
	 LQguyk+KxzGBf3T2MebTFbb+9v31NWJLqZs5De6JBFNEiziuoZreNCKHErrI3geYnGG9g
	 MDiQzgREjlurXLCkN4ivJ4iRENY1u5xVcyYTDdYjCp5Yd+GZJLuO/ldsg1DCK13lG2BXg
	 j0wVkX9ZgaMTzZTSuvpkFjeUQWXwEUNJ/dy3Fx2KDqh3Lao7xPZLdDRK9QKJJzPbp5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd;
	arc=fail smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21A7606A336
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21A7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92446832f5cso17190996d6.3
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610595; cv=none;
        d=google.com; s=arc-20260327;
        b=JHwZ3RyZPm33ZMb0EIRV4AE7ldw3cF2T2NUlFYAkY7yTVlP9GybnXgVWM5p8G2D9yg
         y512QbNVwMqO6u+XA/kIQzrIeF7qLwh2EhcxnsoxdA51sPCFmdmFVBgdTOAGrXd9EPY9
         rpNoMc3IqDXYp1UofkqNdnjgv0syoMYQw2IDZxsNP55edBGDwcft0pLhsuN3rBmljlG0
         gw4LEcU0PGac41flaX+zsnx4ZnmqlHOVgnDu1I2MBN0zdi5JQvNQSWiRhsJwBqWMnvt9
         uzfmVZ1Q4m/Y6Cg91zly3k4V/rm8BQWaejp6LDA10m0f+3Z1ifp9Apb3puAT3XHjZap6
         rHkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        fh=QN9Ij5KWAG+b2pZ16IhnRnXP9mTehtlVcuEc/grXEsY=;
        b=mN+TghqA+xtyH1WSPeIR+vDvWtcBhu6iXvGNlr5ULuDATZ5Agsdyqbhtubn/D0J6mS
         ZsYpA7AFMWPqQly29u1u2Z9rA/raEMDdosWYcRymHpRbVrM0iPXKI+j9c3HuN3qUWW0L
         rn4hq4Do9yTxFQxJXoGkxtBfPeg8PlNjUL+oODynKQFAcsxLfVB4ilFknNu9w2UB7y3O
         9xvxKpM2ovDUlaZqixiDaX/Eux8Hlb8ikFnERF5DsPU9ARSN9gJvTZbhWgpXu/UYP4B2
         D0JhBBXnXPtj9zFmvRXJOUxke8zGkDLRWyc7crCy8dAF+cu6XHq91DZ1+NJicO8ouCTs
         ubdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797610595; x=1798215395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=ob0xJXKddpMMPOAF2wx17xsS0XgvVefI7a8y+PrqvkkrbXK2jsPT21GSZo69tvNaMO
         333a48Tac7QYKnOnY0XY89KvJaYxjr8NQdCyLlxvHsuWtsHMtZmGB6ClACXm8aY9Izpr
         8jTf6XLDShGTyFGB/Q08XtFxmeqtLriR1qUKQnE1Nnjhib+te/WXjgaV6rbb/FXwS2s5
         2j3tbWQFPUnju5XiMQl04tgdALtmPFfpNp1uN8PCx+wiKlPqGFnweovvYeThc9rlRAm5
         A5mVPnJHIiSgesqoopwGzYD4R25nkonfDdR2pYgQd+F/MusvOlKCc48XLEwg+q/Rl5n+
         jjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610595; x=1798215395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=PYFDeeRQF4/Vy3H01wu0PsTkGQW3RbQSulex4zNW2iwS5UAlTqbQacVtouuIFgGPOX
         2Jp5KdevZ8hhQ0yhVzIdVhpBHh5fqjx2ExtZywX7j02MGMHPA5+QAgKI/mVGgdV01yup
         39ctDV+b4FrFoiSiSFASPn9eRBHZpWOO7nTi8dU7NeJo8+4SAFdEnr3aBrp7g1gaBxkg
         jztrwN0DXgW+KvV12KYfW1iLMRHjBGZvhxKHa66HjPp1vbGLtoGxbKeMu2rdRGQ+kXsv
         DDtOdIiE9Mf02ZY49ZZd7ApeR+RilWUJNk+y0rvw6fdAXNEITuWkJ1WPMkhVREfUNKsf
         mCeg==
X-Forwarded-Encrypted: i=1; AL+hErFVD/GSvDI4w9RONVDd65ZI7ylWbqpCee3yDM9MwgY6ZNlu2i/23l6y2/U8yI5CzxeU0yM9YgvPRNYgpcIJvu5T8djhtWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgE/XM4i4FU84PqXj8sg5pG5cxEsF2PHWZiMwr3Vxc6zzooadI
	BHHwi5VxsHuTKU/e5GiZT6qbFbR9UVD9qt0q7CLT1/MMSY5jcshZlK8hcPttLddEfQV4FXjLG9f
	D2ZTtpERSeQxbQ48p2JzfwdDzB+e3m+15vOV23K6t
X-Gm-Gg: AZFdTZfkL0dK1jQ7WnsY5OUGoP894wtqECUwKb1xoxX5otuk57V+FtsQi366tm2hGif
	TqWjoIbTsw3f9F+q48CcnkR3dSrMUHM0eolIaD3ejXHF9qqisim3IAxtb7mYJ744O85WHsVpSjn
	woqxeIp9mp8XY7+TTn7FShMC/IsN2mRvnebzQtEAWg6lSuIs1Nb0gXDTYvxLxZqunnxYyqWYEkb
	XqnNRF78zV0K28gRMAOJi6+zdU9NntevtC0dQYJBYO18GYwBoeiLUGoIrrJQeUoLb7c1Jcnv4JU
	6qi5rGB+LtR1uGEOLM2YPQnwRhq/J1wWRw4iq91DzzdwMtP/XbKq/KoLJJOMAj/qMBaVN4iAuyA
	My6pd7mztsn76hwER/sqbG3eNQ1oJOkhTXdlpA5LdAT0Rjs0saYwQ6UTEF42G3jBSslI0Po7y/9
	ia
X-Received: by 2002:a05:6214:2f0d:b0:923:c6dc:a72b with SMTP id
 6a1803df08f44-9245336d32bmr112495696d6.23.1797610594750; Fri, 18 Dec 2026
 08:16:34 -0800 (PST)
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
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
In-Reply-To: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 08:16:21 -0800
X-Gm-Features: Aa3M54r8ln3rUiR5g7SGgyJDSlnIjZZeYsX7UxTPt5lhegA2MZur1qhHxQlaOJY
Message-ID: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>

>
> I'll go dig through the thread, but I think we don't want a way to undo N=
NP at all. The whole point was to make it permanent, and a lot of the secco=
mp and LSM logic is predicated on it being irreversible. Why is this flag n=
eeded?

The idea is that CLONE_NEWUSER | CLONE_CLEAR_NNP is both useful and safe.

It's useful because people want to run entire host systems with nnp
set but still run non-nnp containers on them.  That needs an escape
hatch.

It's safe because of the CLONE_NEWUSER.  If I'm a task (even
unprivileged) and I make a new user namespace, then I automatically
have full capabilities inside the userns, and I get to be root inside
the userns, and I even get to set the id mappings to make myself be
any uid/gid in the namespace.  So letting my children use setuid-root
programs inside the namespace doesn't do anything I couldn't do
directly,

A task in a userns is already effectively nnp relative to the outside,
and we already rely on this.  For example, a fully unprivileged task
can create a userns and thus acquire CAP_SYS_ADMIN inside, and then it
can set seccomp rules without nnp.

--Andy
