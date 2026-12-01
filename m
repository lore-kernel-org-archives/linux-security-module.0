Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163479;
	b=ruAvA0od1Sfu18L7c0CqFVO263p3tO3a/pmTsKXmbPrAyiXE3Sm39OUHKQU+ErManIrx
	 MxZXZcMQ5t7MirfKXijq7Va/KuJTd7vrekcCLLv8hsIutjW8+slZUwneyuHQP5kqmRg2x
	 42i9LH3ulb7IB+5XX4WakBfUYXdv6RC09CmBmIT3d6u8sXqK5EmeubLjr2saBPChLO9Oz
	 3QsMakXBAV+67IeFx5/UnuRp+Uo2n+kiYakATM/wUx/G1DWGmspEZgXHiCifu8f44cW1s
	 jqxbLE6HihvPyxIkqnbgqFvoHJqSW6ESwIR9INTx6WdjmCsVTH8+Lw4ypHcdXADVPdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
	b=POGWWJPqxOSE09v6fMwW6g+/Xin4tz9C5/P3VvW0Al2amLurVojMsRYf7XxvI1isS+cm
	 q+jTwGvEI4bXgQpcwV352jr8Qi7uWNyggcg38+YUmfo6RXAnWN7lUlqG3MHyEDJ4db/jr
	 yXER8ODDVnfmqEEJa+IjzdzgdKL7tsIaSTIThHAXMNb7crh/afNbGTPymeSlW2EL9EfEx
	 ppT5lEm1wVWu1FHR5VNWuwJEeIdz0FXv9LoD4ACzChl4Cjl0UpkDV5R0xpCHHJbVQY8do
	 3B/Jh9JzFHl7v+JumtNosKwl7ju3YoCxt5aGeYAs5RG4S+5vhboRXHLZeXRekWSviFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991E8606A32A
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 22:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991E8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae81ae52ffso95467731fa.2
        for <linux-security-module@vger.kernel.org>; Tue, 01 Dec 2026 14:17:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163477; cv=none;
        d=google.com; s=arc-20260327;
        b=L650BLLNG1s9jE1ui588kqGTTbsP0FOId06TZUCm6rIBf2alLrm5/TB8dOG01UPAXg
         9LpUcw2Xr6HvdOMrAYJ+IcIysgQlJFv4oDKCqb1S7FMrFYAcEdhpgiefNPhYo5UI97iI
         OWayyyrkp0CyQX1Z8Bp652yS3KEJksqDYEM0QUTSEjCa36C5T4+MdeQsddhG/f3VGQ59
         1W/BvIj72H+4h+TKdwZZ5ZRzf8D2l/jlTb4zPGrMpQxSyklDuKVqZB9j2FeCt941UD85
         EaFMLlbe80hB+Jxi4TLOmzA5+ixygbcYDbbK8izyriMosCI5WPJMWg7ZOkwIZknWBSws
         zP3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        fh=R3HwdT+HOk/2JwSy+TJrzEuz/8n8ltzzy67G8IPAkB0=;
        b=YJn0qCglXdrFJd5ouleeWAukjLaNj9FoRiWYyL/S1Bx/KaeomJmK6Oks9zp49Aoqpa
         logu9bowo0hEQbTYVgOBXWcqWykqm5+eDSM3WtQYpPQ6Z6sfn1feH/piZCK4qjMoJJUR
         2oJFUd4YyHr6Xg38KXoAxhuq98XePlUl5n2YxH7nXfFTOMxSEpDq5X5FvZE9fP19xd70
         /Lkn6V9KjA5f5vBKaQV65YS9fktRXduk9wD4tEtKZ6xcRwEyE8S5P9w8JCv5TJjHet1T
         cIVW1UVyhZRDm+gTONNgETlG2J2BEqrqAwrR+T2N8eK7GOD0wvjV8CDom/n2OUIcrDYw
         5iQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796163477; x=1796768277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=K9BFnPDKGjZK0Y6i8iZXxMvtRBcumVRnYNPOkmZKNsYgXssNteIQPNXksdjUzSFTkp
         QGMkyCALqUyRbOLTFImHFSFytZzRl7cX+VLV609lfbN8HNB1p83Wu6V5o1gU1B0e38GJ
         3r1tuH8K7W6bkPOLhGFeabYI9wm+fRq/wCnq/cyRZ9Sad+rRUjYgOFTwr84PlK4VdKAs
         X+CH1B+khviEE6EfkDfkj2MGWzhMg0n6SnzDIIGYdRX9Jk5vaI6kHYXknkPrQwNYTd68
         6/N7AR5wXol0wjb9gTpOu74XB40pPfXxtn0fTl8Cd+p2i3nYcBaJfcVD3GdmejXN8a/e
         kRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163477; x=1796768277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=KmHc/TUuP1TYRWUEsCixD1+b1f37Y/WEDJzPuJKLe8QqCM62MAesG3nErCKf8ou+Yn
         vdKRmW/YAb4e2/EcM5MewsHHPeyNYebb5CpY8n2fCVgla1hjRIOwKRC2O5nLZwgyfxHb
         7BcGadqP0T0KZ0sWQeTxs6yIVe+1LzCpzPus+ADOA9ZVx4wu2vWnztF+bEPwlpSuF2AY
         G9IImutp0YJM7ZsS0VK4hjtFMsRMtTMf34UuFecfQ5sFpgmb196FqOKPQVivy+vCEM8e
         IDNaSBRqShef5XULxyDf0PX+FKfAIi4wnX+56fwELKGp91wVpCDtQe6P5ajkHCDiy39/
         7mFA==
X-Forwarded-Encrypted: i=1; AL+hErHlPcjrF9mHR97GXf79FutMm0oyi+Mb8nZ/8ahdMOQDD5HYTraiOwDO1ipMZ5BJ2zF9pDpNoHFkwaIx1Bpnuvh9QuxbT/w=@vger.kernel.org
X-Gm-Message-State: APuU4Z97+dCR4V0SkW0OsFti6fLC/ICsUk1yGFI6S7D0F21v486LWtG6
	4dCDePZPQbuYyJoBgtQxq8oRK5v78pYkvHiU6OqY/tQ+DWOLpxaaI+5tpxbW9p6pGTDoXQUunuw
	lCSM0o9qzasHqXZRasdAJjtC9g08qhhKkzAUKsuVn
X-Gm-Gg: AZFdTZeYX97jTuJxiwWz+zV5dud5JsEo4UWweEtF8MSLhRdjMloIAw9v8NXuS8XQGFG
	EafhC31nwIcz16jriYExOJ960gol+01u3Nnl/LCBIi80HiCLBlaoiAO5nzY4mC8aSqgJy+9rcKb
	j+RDHf602aMpNKRzZrqMjV4mqAqUuInzANBBTZOLoo2dcF8RP/ZiLTgJOvlGAWzBMqQmPNu2kg0
	yzIjOv4PemJwJHiifyhLM+e62/WqQlw3aHet16UxrLl+lPkjlxPhfcfERPSHJiV8itNWs7/BNH8
	HM1stQYBwAdOXcoRNBUSFOIqwA1lKgSKVEnYYU6HTlNQ8jGqNSS2mPR+LrLrZ1UgEN7Go1CznXv
	Qhu81J/VWOQhf9igeyYo9a9he3hB9i3GYzA==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11593576e87.11.1796163476409; Tue, 01 Dec 2026
 14:17:56 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
In-Reply-To: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Tue, 1 Dec 2026 14:17:43 -0800
X-Gm-Features: Aa3M54rwqWNHHomGED6PL9OOiKf3mzRzZcduQj7JRPZu_gNsgdysdvmxFfv5SCg
Message-ID: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > when unsharing userns goes outside LSM (because there is nothing in
> > the hook that indicates that userns is being unshared, so it can't go
> > in commoncap).  Apparmor implements it by only allowing unconfined
> > tasks to do it (and apparmor devs are welcome to change this policy if
> > it becomes useful).  selinux adds an actual new policy
> > PROCESS2__CLEAR_NNP.
>
> Sounds decent. It's fine to add the hooks later.
> Send that soon if you can. That doesn't need to hold up the other stuff.

It's sitting here, with apparmor and selinux hooks and a test case
(AI-written) that passes:

https://github.com/amluto/linux/tree/clone_nnp

(The code is drafted partially by AI and substantially cleaned up by me.)

I'll send it out later today or tomorrow, but you're welcome to
comment even before I manage to send it.
