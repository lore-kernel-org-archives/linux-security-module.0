Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797705979;
	b=jtkC23nx9Kd7RYALVtsli2FjITDY2VhH1lcvANtDuuEhc/qPRUAytBdRxY1B8IUcZcMW
	 5H/g7JgGc8qdonA8df6f1nyys4+OvCi9CfWsRr7rHWFolWmUyNZHY31GtpxONICVA0VDF
	 btaWvh4RnEQHcqMTtwWW1YAutVO8UqmIPZ76mx8uc0ZkrYRixk44QEYHXwfEE/vf7TfC1
	 dB/bwEJzu4+eNR/kKqPB4YUfyvDxwqkNQEziPEk6bNVhXuxAoMWAXDZrTiqnTCnHRKdmp
	 jDINefUgS+Osb50gbeZ4acEo+VrKgVnnOWc8RkL32/IzAwlufrDGpsYhkT18xYWE+Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
	b=ETuuCjwun4Yj/Q1HVLqDoCDIBLEo7LGsm7Dx/KbzPN3SyIwxV55UFK/52T9TlB74OSFj
	 NDTUUzyPOxLYlYgoakIxpPsvs477c90DzmalvD/ArDR/LQdYZfY+MhUn7YmB6YWf8Bj6O
	 5Z7F6fFxDoNMfBNJ5LvkQW9omrSiDQcjdchk0f82P39OUdA62AT+uJe8gTd+I9MU15WKo
	 j15XbaWsN7EgOd0xJjNm34QI6PaA9indRLTQ7JUNP/VBYayhiQ8mBQXkHpSRxG60a4gsG
	 T4COo17MfMW1P+kDecamazaYz5SCL4BP9lUw9YgDVoh4OQ65JUf5GHvfNyXfVMuB8nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Cix/k1zg";
	arc=fail smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B53606A332
	for <linux-security-module@vger.kernel.org>; Sat, 19 Dec 2026 18:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B53606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cix/k1zg
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so2097084e87.0
        for <linux-security-module@vger.kernel.org>; Sat, 19 Dec 2026 10:46:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797705977; cv=none;
        d=google.com; s=arc-20260327;
        b=ByO2sanagZxDpvnfxceThLhLQoddOhUf/P53ZZF+mSbLEEkd514RdYxtm2WE+2vG9t
         KfP/gALls8KKdUd42SoWsmDRB59ia18WV0qUC3GGGfw6JddcAztKBTExWEpS4DxRraXx
         +WefjwqJTEKXpYZrYw8RvtS3FW/eUM3uSSEziiMyvnFuh5eBg9H/SCzhCaJrxICAaTIq
         rymSr8g3mlb3v8n6sRSMvEEVm9uANKOKDF+VmaDQHV8whH+5MQoCC3AzlPBJIs0Z2bbA
         IG+dhwojADNLdaqZgWZy99nF49IB7tPZIar/RDFOMrXQn1kNKNXThZF6HEogbMyUkG2c
         b2FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        fh=ijuhrHJg881iyN67yIuFBBV8YfhSik8GK7Zi7qBjcDk=;
        b=kfqml7eapXNX1sncN/ht0UI+drIB2iR6Cdt9/DD5rYTi1yojhbuZnHAlDGznok+vuu
         dv3mkzkGXdL/HsNQEikwo5QtMPsUzSz20Egot3MKDg3HXmfpd48TbspwBMMxKYkA6XRi
         gt01/d0OipCv0Uj/lTPkCMBtbF2iUMrz5keNeaMRyZoOzNyXRdCeRa84XjDuqEYDPFWI
         np+PAfMK3Zc6JExctKoPvKgwW0V1I248MUCGwecOGhS/H/TeJRIVRjb3HAwRiTlQMQs3
         xDAbyBezZKSnha+eVmYkvHB2QRJAuB6uBZ2Wk0/FU1ox/Ss+GKvRdkR5UdQzdvcqENWG
         roxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797705977; x=1798310777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=Cix/k1zgZspKgYJ3FdkKh8RiXm0PyaOXou0EGXvFkD6qwjPjcE6vS56EHMp0izWrk5
         vLgyPdqP0xuUXBKgE+a4XcvDPZ1Tov+Qi2C1jfffi74u3KxlQ7nsgHEI9oKNTMz8NZGZ
         6wJSrBGu0Cx2qDBq4KuW5Kqs3yePrtUq3s+rqgYhe0VG8kCxPXaNwGLx1ZEX4J+RdhU9
         oQgQPm3M6PvMBGwj0Eifu1YbAASypR9fpn8JMkwuApUyLys9Dt6/HlQZIVSjatzxT6pw
         nEShI4jZtwi+9PPmOcEc2UWY6FJ7TNMNsB2m+/fipWCxiHUmeoPgoPUKl1Cb9YBAYKJR
         lmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705977; x=1798310777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=PKgexeCem8SMJ4TbI3CzEbdzM4nyVSer6STqkYjHuNJPn07Jkm0rN1eqGZmBnfMLGE
         ydx7OmWf3UQoQ1Yu0Yw3WjwouBvznaDKhNA7pY4p1pkS3IGrrIw9GrjOF+CBCqfoFd1j
         HssAISxM2rSrZZZSk1zikxBSyPkWNOk9gnvMu0pdHeq02fs88fO9Da/f9vMimF+PapkI
         DvHqZEjDEHs9MY4dtqT/5IgRk1TqSYgh/d/h9hUWvPqesbGQFgl5w7faKbj4/3T7Xib8
         Qum7isVi/nV+qUYpu+7qrX2lV8EGA7j4NBFX+1g0Tlz5L3b+my+zx2Qn0C+fHGqSamaB
         bI4A==
X-Forwarded-Encrypted: i=1; AL+hErG4cSnJxpQQDMzwfO0dQiasvsf6rluheuEzJpnGzdHMyHUhBFqFVbwswJJM+NX2VsgGpmc77e+3lsORT4ONDCfqnbZyfZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkJgdsYO/nRRs+gxboijq9RJB7HHUUGsbn6cEKMdTrlbvkhbyb
	7KUcVNlbSQ+C9SOFsLHh8N+ZThOhL05DbKKN1vFvS5K+uRqveS+0fKx+M1fosEygXRRt+3Gk43D
	O3fC/FR/1Baa5enawoI0O8VglcG7rhDuUt7Bu5+xU
X-Gm-Gg: AZFdTZcUYRFDIo5jXQAUxSnWG1zva2K/CaM9mm8lhPHJ2298YCXWdRpvcvTh/VHi7To
	sPwQ3jkz9EucL49HDSVZ7qRbG7Ku6jdSutEouxKcCavEB5yNeN1d57m1ysnb2Cg1fCyBwPCsVpc
	rSuwc/JKFsRZwVSYHt1la+0nU7hz00tHAQA0Yq/PKDgdm7YPhmnPyarF8JMY2+9uFbxiyBQRDO6
	+UJb9B54CqUHlM/29+q9sTW78SQwSNVm+orA/NTqVeUYPkCmAenO0dbunydQMZPR5Eyjt8ht359
	A3z6orlDBCEQNOV+HiiXnaFNmbD0eYRWZ7NkJuIy1y2LbPhB5MnF2n5GqLPdM9tnBV3k+8bDLh7
	tqF0V69t4d9XY2dmq1YPOxXY/XMb/TGQpExog6z/UQAzxpAqmjOMO5+0=
X-Received: by 2002:a05:6512:3a87:b0:5c5:5c16:db84 with SMTP id
 2adb3069b0e04-5c580a0cb2cmr470525e87.10.1797705976594; Sat, 19 Dec 2026
 10:46:16 -0800 (PST)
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
 <1797613639.94342a57146408d7@kernel.org> <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org>
In-Reply-To: <1797617882.e1a12170592c97ac@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Sat, 19 Dec 2026 10:46:05 -0800
X-Gm-Features: Aa3M54oiUfucSXUsPVqN6_WFiFppeSDe_F8zDqjCV5sePv-v2tSkSyHVu-V7w3c
Message-ID: <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> I think you're right about the hooks. NNP needs them because an LSM polic=
y
> may rely on it, but nobody can rely on a new flag that's documented to
> go away with the next user namespace.
>
> I'd want two things from it:
>
> - A name and a prctl() of its own, so that nobody takes it for NNP by
>   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
>   would keep reporting only NNP.
> - It doesn't count where we ask for NNP today, as in seccomp, Landlock,
>   and io_uring.

I think this latter one may almost completely defeat the purpose.

I thought about all this yesterday and overnight, and here's a sort of
philosophical answer in the form of a counterfactual scenario:

Suppose we we back in time (or had enormous staffing or, um, enormous
LLM resources) and we designed a spiritually Linux-like system from
scratch.  And we wanted to get the security model right, remembering
all the lessons from the last few decades.  I bet we would settle on
something where exec (or spawn) just starts a process and does nothing
that that a process couldn't do itself.  The evolution of a task's
permissions would be strictly downwards except to the extent that
another service actually hands it a capability.

IOW the result would look like L4 or Fuscia or even Windows :)

And any task would be able to ptrace its children or seccomp them or
run them with full syscall interception freely with no interaction
with the system's security policy at all.  (Okay, if we went back in
time, the debugging API would not even slightly resemble ptrace.)

And the system would have /dev/kvm or something like it, and it could
run a whole little bubble that runs actual Linux, because we brought
all of Linux and Github etc through our time machine, and doing this
is useful.  And, inside the bubble, no_new_privs starts out as zero
(because that's how Linux works), and ptrace has all of its warts,
etc.

And it would be really useful to run non-VM containers, even
containers that work *exactly* like today's Linux, because, again,
there are terabytes of useful software that want this.  And the outer
system is enlightened and even formally proven correctly implemented,
so completely unprivileged outer tasks can run a little bubble inside.
(Unless their parent turned this off via seccomp or whatever.)

And here we have a choice to make.  In the outer system, we would have
a fully strict rule that there is no such thing as privilege elevation
on exec.  (It wouldn't be controllable -- this hypothetical outer
system would simply not *have* file caps or setuid bits or even LSM
labels that are consulted on exec for any purpose than asking for
permission to read/exec the file in the first place.)  But: to the
extent that the outer kernel views the inner tasks as tasks at all,
and to the extent that the outer kernel implements exec for the inner
tasks, what does the kernel do when an inner task calls exec on a
setuid root program?

I think the correct answer is that the outer kernel should honor that
setuid root within the scope of the little bubble it's in.  And that's
what my patches try to do.  Modulo the obnoxious LSM interaction,
since we don't actually live in greenfield paradise.

--Andy
