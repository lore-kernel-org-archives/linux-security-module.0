Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915701;
	b=i6ZI5+dImtG32Q3am2Z3ZVGUTrvCR/9yr/J3XWbE6OXygjwTdmuSrJ5ekSLLoOEE7UWQ
	 n5ebZP60IlSdcX4rgU5SfyzkDxqXTeYI9L5kRTxOlanvjDEr3sH+vBvMIwR2YWyEKJfen
	 hHZ5fFivosZ7pJbpuHpsUUZ5AuSpmC+JqCOvML11HGKrZhnEi6eERjfRf+IgZeP6rQaWb
	 +we2kocLreRB4S7Cs+DexRlUeRB5udrn2ucpHuJKpYR6RR/PN+0e0/ueA1GDw0+HjESfb
	 jyYRIxzLoCnxUdkyltrZUsBVeAR9NkSTIj3Z3Xt9qujqTO6K5RJoNoPBlvkbJLA/Hyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
	b=pVQ7FCxKWHYfdWz3gP/IDfyakVlzdlkVjvOclS2yN6wfnmbJ0arYuQyq/wzjOkKBqrUT
	 HJMQntQXQQF+draZEdBc2Mqjl/xeKGxHzDM8SfnHXzQweE1kBd8etMZc+J2SX/0d+JMlS
	 4tkfxsZPeZKI2c+dPz3tYXmshNAZgz2wbr6T+9OjfD8KeB0v5B55sU6Cg4BmRaStB2e4E
	 gAq6LfUr84Ixilgli22S/iyTw7jrEdgx3BRu19adpOGC+M7kWCOjf4OuAnWwqyvS7D3bI
	 dwCjvDgrtMZZtumo8TFRgM2v/UF3oiGZIG4hwe9lkIgwQo6KsIS8VjoOOp0t4c2bjMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="FPS/IHv7";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B318606A32F
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 15:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B318606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FPS/IHv7
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1844473c88.0
        for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 07:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796915700; x=1797520500; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=FPS/IHv7I5SGbolSCzUWlMeTIeSnwDWagZSO7Ib0MLzwCcUGLQf4MgQ1vsY7n3Ch5Z
         Qtdjfn0ey8XuiVgOBFuUibJsGrtWNzp17V4a0FSgu9H+EGz5fyXoZlXQZV/MVB9o0OQ0
         BGjWjTPHKwVMN5yg7n7WfGAzpeFeEwhAIQFTEHCETgOMpHYZEafPlwAm2QslobszE9AE
         ZfcIJnDRchSA3IG3SI5zvvlIxyWFgZ6FTnxINdHOyOXuiUmtMF7EFrDs+NYLHZUsbgHQ
         qdiuFauipl6nDDnYBT3pL0HWOk0xq4H6I0dg8H82zuXpX5yDKC3ZcoM3aooirAAyeFnw
         V3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915700; x=1797520500;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=dmPuGoIys5+U6Pa1NCxhMw47Wg/UmEjs1CB20R526uRVwhXGTNK4rEIhToPMqTS+E2
         AHBtaQTumSuLq/0Jxx/7tkfxb2TpSpid3qOxrErZWZxGP1O/ZXFeI9MtEPKjX/m5ktTr
         5dWkrnGB4eYriNE/n7PaX2cCTZVUL1pte1QeGI4MMjvveFI47rKnwGFdLUmYToIjDKR6
         s011tGH8k7BHGnSOlSlWu0ZxGNxQiHpPA8EXw9Z++rkhOK5MCmN5+smEFkkz7Z9q5jIt
         eFTBiP7l4BUSXwv8/p5L0v24RMxiHFiM85leUa4zvnbO6kADeabhJGoaEHFn9ahsMowu
         WwVQ==
X-Forwarded-Encrypted: i=1; AL+hErFfwvmu0Ljw2j2MtMEzXmHLFkZ7UJOaAP3gYSRxumrTBa+fE/gdFsC04sv9XOEE39cGOMoTOKU4wlqyin8KDgp9gC0vYog=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nCZluBqW4bYQYeBc6KHobWDRC/0sJVqLXhtHgwQbd+e8fvzvH
	YwUmETlhWBfg65x9Nu+l20rYlzuwhVsf3b6dPvxS2y3ob6D/DNw+9ekrbfDWavYU7g==
X-Gm-Gg: AZFdTZewiq/FBoQfJIIkso1vWkYk1MrwF2z4qtQ7qIDzTUr8U2umu6CQlTnogSEvTnG
	5Obibj3XYgHB7bT7lZRyhzqyMTfooT0CoZcp1mxnFeymXWzgVqFBmffJAvdMPeZSzLTWps8vobk
	Px4gBMvR0DWewc9JMGNf+XMP7a4cJn/B0rJr8VHXgPUfwV6bmZgRder2atekoS/phsIPIGXVB9U
	kLfyfha6/AJImahvftawTqk4BW5M2tN9YcTUkU5PeUlk/FcxSQCAdk4jlpI2YF1G1SS3+cCXyr4
	SS7p2WOlSxqqBkW4SsxOv8kiDXFjNIqLn/up8ANc6Y7fAmylM0/dAAT/nIOH9kIbsvEsaMEKyVb
	I3WEA+mnF47BUl4/HxxLILaGPL9eF2o3FUyjzkK4gF6Qyqb6Gt3bnpqmgmy7Z2zC/nF8yzsEBpV
	bRcnaUsJDTlD0rFj3iIIC+NsszBG1Dw7hYxv17F8XQvdsE//3NQxVssvUIkVskcSHqOYDLjoHST
	Yv06e3avQY5naNZIiwrLFkGuEX3QOdlNusbzFAuR7CBG6Fi2GAkPslcRV0K0W3Pl0CspTnhvp6g
	v7bnvaVNVcSwvbQa06FeN/zlNonW+lVRRsGyxuGlagYoKCtHoy7DtD6cIpGRsWYSZGQdXg==
X-Received: by 2002:a05:701b:4246:20b0:15d:fb47:4268 with SMTP id a92af1059eb24-1b5fe8a361emr5260446c88.21.1796915699610;
        Thu, 10 Dec 2026 07:14:59 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm18680157c88.6.2026.12.10.07.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:14:58 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces)
Date: Thu, 10 Dec 2026 07:14:46 -0800
Message-Id: <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
Cc: Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 linux-kselftest@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
To: Christian Brauner <brauner@kernel.org>
X-Mailer: iPhone Mail (24B156)



> On Dec 10, 2026, at 6:27=E2=80=AFAM, Christian Brauner <brauner@kernel.org=
> wrote:
>=20
> =EF=BB=BFOn Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wrote:
>> I'm thinking that this isn't a problem (except with LSMs, and I have
>> that covered).  So I actually suggest relaxing the rule so that
>> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
>> allowed, mostly for consistency.  (I'm less comfortable with it
>> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
>> least the way I've structured it.)
>>=20
>> What do you think?
>=20
> Yeah, that sounds totally fine. The caller owns the new user namespace.
> Which means they have CAP_KILL over everything. So they can already
> kill(2) whatever autokill would kill.

I feel silly :)  I came up with a far more elaborate argument that the calle=
r could still kill the target, but yours is much more straightforward.  I=E2=
=80=99ll update the comments and such and send it out.

