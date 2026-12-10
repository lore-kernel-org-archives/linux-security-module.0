Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796921676;
	b=0m0QGTQvG7eVwkyfRX21c/1VgGOM8SAgHHFom0J6tigyDwD6jAxFOiYMwnAWX5Qy20W4
	 nmZNUxFVipAGjyoC44LJE6dRQrIHvpr/dzv18KzUfJW/8IIL0OjfDyFRYXnx4w2zL61nU
	 wlTt3PWKbBpy5N1FqPeC75bzsf+1Soa4hKTLZU/oq7jFGMcPNs6KLqW8JJ6vS1xQoeHTo
	 gxgbpke9h5UiyIwakMTDoVKCweRhgz77E7xoRGwn3vfupPsYZV53fu1LyAnkHTqBqBWVk
	 0dzLB2CRPmeV548jkhx4pOpcK4nTLJVxioNay85b4IWglp52WqKjsB55XmiIwzRINBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
	b=zdre9woEXmvPsrzXUQxcFafLQtX/L2yD5fj1Sc2PzsIQHPXPzssQRzdL7NeQpfkVkY4a
	 dekR5ndZyiCt/5QbVD44NSFK539pJON/aqkt3lkKqaMiH7IbOit8Iim5LgQkt1BcbjdEm
	 qA40Hg7pmgpgUxPUNww5mA5NwwAhYlRDuDcXTvG7cOHsNhku/bL8oae0l5O/r7DxdWDrv
	 VRmGTtQTb/8PzwNXbdFDlQZUrwUAb/Sl67ES3UF0zJ0QsJkm2opOQSL5OeEAPhLmyZ8Ih
	 KhIGEResWOCVL9P3bwMWvHGWYt6zNZme6s3ZZP135rGm8HEmrJ0UGTN/b4SrFukwm4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmFRJt3s;
	arc=fail smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2350A606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 16:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2350A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FmFRJt3s
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b035644debso64551fa.3
        for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 08:54:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921674; cv=none;
        d=google.com; s=arc-20260327;
        b=fR/TDamwFWnyLFp2lVbu3WT2QBXMU4ukh4/A64eeBINfznReV+DGnhPhIiKUDr/Alk
         OEJH5pE8jOb2Hgf3/EkOVrOxeeu+S0YQn5FI+0JOfWpa5Ml+xNshYVzGAfkctXko6t0Y
         lUb4w7TbDs5AMcOQrRlP98BDFPpejU1b7UzJ3+dS+If2ShbvCN0vl7vn3+cn+aRqEyzJ
         N/j6RlM1YTARLihUD/xyYbkyxck8T129V3Sk1+FgzYw7wZboVWf8SceYqMyahOr/NBsj
         4cN2LrHLPIm0terOwhTMrq67GVR8+sZuKxpnpdAegM7WuSRmUXmTEukmaGVp5hHBUAjP
         kaHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        fh=fxnwOMeDbsSiOTDJ8Zs2PBm1F4rUo3bmTRRCqDNv6IY=;
        b=oRPX1R8I9Yrw+6pYlK3i6CdHuZM2NTdkA4mOcEvSoFKi6p5E6Lh7Wmjth4BoqS/eUK
         T49mGr4G3KdAwXOhh8fVAGf6blHuIxydnh/ZQ5k/oe7uGji5II9SfMYMgkcCSfu8Dvwr
         NDSMwzNPkwPBGmNSq5Ds+reZQukp8vLCFQr6JvjrcqJZw19guYk7uNiuBt96q2CsURNX
         H2Phd2ll7NSeoKTg9xa6s9RUdIvSwWJ4U6LWG0O10DNnVDm1x9a1LDoHUChmnLzVKAxW
         QV8crUx17AVs1z1LQEVIGg/WMD06Addlpf/iobH0mH5+cul8NXvOpnS/k5tmt5PzrMc9
         YmuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796921674; x=1797526474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=FmFRJt3sySgtozFs0Xke2BDo9f4VXv8R6B+eAbvbCqazxkX3h8Ss9rVntYizB3J0zt
         AF7iHzeQwegvMgv3juCDTxL/uzyyn2WybwigDzk8BojgfAwIsqPPuetA1INioE0xuILZ
         sieYojQ970QuMZd0kgvl7N8lVI2PErUbCLZBZQ3Wu1P3b3wzK7d48oTlAdmPE9noJyL7
         eWa1ldXvZp4GwkdtO7Jp61O33bM+BI7pvVIn1X/uC8f59WMCaab1im/nPIHhDRzxo6P9
         6qr3nQJOgwtMtq5MSi/eDoRZx9A5dCCvGMcolcW9rY1nicigTUj82A1Zpa5wLropCO0f
         5Oyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921674; x=1797526474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBkWpQBp0hGNzwlxtf7AmfJfSU53dA9ObrUQLAc831w=;
        b=a0lihSNNQoGFot122HuEczyl6wmu0gjCZtSfsje4po35QqsQcAJ52JZ7Y+2BM125AB
         yw45csY+JE2BpK5kzdjzMktQo/atXdPqRcuaGqSvysRXN0XEUB5oU0TRHuboHxDP5nHu
         fHhxJoxpGO2a6oAIBuW88aK4J/q1V8++vMO0ZmFokpTTNYxUxQLT+Jp+qi7gu0lrFRDo
         REYtpf9RxtfbHPqptGtIvjgb/kWM/mKzQV1sxqSdM0lYKhJZnSVl9gz+HCM1zRGN24X9
         lUkWHhtaYPxVehUBGsY6XywNzJ7kdTpVW/HmY1LrVbb0TYxU1xTjjaBueULm6v7wUKzs
         4HQA==
X-Forwarded-Encrypted: i=1; AL+hErEkMDomW22EfJriEy1wW4CJV7T/yJofKqaxkqlHBmJ9zWr3xeeXwJaJw8fOQJvPwikqEB16/Rh1V1Az20Z1LHDZoY6CoLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGUbkkNmKpZgMQHbeurTf+s9jEPWSTrhOQnfhWB1VtacKLea9O
	h1lOX+NOsRc8WZQN9dpeMiWRl4m1H8ptq/wV667/z7Zlnn85jRQfNVk4AxaJ3XKzv9DxQZ3ybQC
	8ckUpZ/HsUBlNV9IHZ+EFas22rK1hJwV0rmpYW7PE
X-Gm-Gg: AZFdTZdQWWiKKv55oGNDff/vrMYzStajuO5OIqFlZR/Tj9Ra4MKgvV7z+rSdWzlLunW
	hOUfjgOVeBXWsgQXnUJPCP1IcHo//az5CubTGYrBGesbFzILcWmhaNX0wKIAxhwMy/pNZWOH/j+
	0rdnvvXbgs6mdGwoIUPTEzw3rjIkLmsrjYSgBS+gA8siNmFfiFBAhtuz+gsHDQFs6iYK4SrO5zZ
	B+RlxpRV0CaBO9l93hw/77IpZo8xhQ1mWdrwd1C0ilQqLrzPZCcJuOpWStfzawqFu7iJUMWfae1
	QyP7rHLIzIOeOYrquT701OY0zl9l8+K2UAIbWAIst+pWgpcQgInabSxXJN6pOarOeEWCUgzdApK
	57tlIwWhvDKvRRqJSlxHg2DKkNaj2EWB4CGeEhrAMmwBEqQ5r2LApwTA=
X-Received: by 2002:a05:6512:39c1:b0:5c3:5382:e57d with SMTP id
 2adb3069b0e04-5c3b4baba56mr1861780e87.60.1796921674191; Thu, 10 Dec 2026
 08:54:34 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner> <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
 <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
In-Reply-To: <20261210-badezimmer-wegbleiben-skaten-999eab1fea1c@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Thu, 10 Dec 2026 08:54:22 -0800
X-Gm-Features: Aa3M54qtDjlj5hSih-09BfoYjzGEPlAsx74bAoIYhEFO6y9h8U-5arXBrcNEZUQ
Message-ID: <CALCETrV1q7_3cWhjcCVxXQYYn72NPytHrkxeL9-AnB92Ap=ayA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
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
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Dec 10, 2026, at 6:19=E2=80=AFAM, Christian Brauner <brauner@kernel.or=
g> wrote:
>
> =EF=BB=BFOn Mon, Nov 30, 2026 at 10:59:47AM -0800, Andy Lutomirski wrote:
>> I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
>> new bit using the existing capability system is straightforward.  I
>> suppose we could say that CAP_SYS_ADMIN also grants it, but then we
>> have sort of the same issue as with NNP: there is lots of existing
>> code, including things that will live in containers, that wants
>> CAP_SYS_ADMIN and won't know how to handle having only a subset of
>> that subset does not involve having the literal CAP_SYS_ADMIN bit set.
>
> Hm, it is what we did for CAP_BPF, CAP_PERFMON and CAP_CHECKPOINT_RESTORE
> though. CAP_SYS_ADMIN keeps granting everything it grants today and the n=
ew
> capability grants only the subset.
>
> This means nothing that runs with CAP_SYS_ADMIN now changes. And code tha=
t
> insists the CAP_SYS_ADMIN bit only breaks if someone hands it the new
> capability instead of CAP_SYS_ADMIN. That's an opt-in by whoever sets up =
the
> container and it's on them to make sure their workload copes?

One issue is that some items in the list are things that currently
work without capabilities.  Very notably on my list is unshare itself.
But also ptrace and maybe clone_tree some day.  There is a whole lot
of software that assumes that all capabilities cleared is an
appropriate state for unprivileged software that should nonetheless be
able to access most of the subset of hopefully-harmless things that
Linux can do.

>
> And don't eprivs have the same problem, just worse? With eprivs a task
> has CAP_SYS_ADMIN and the operation still fails because some EPRIV_* bit
> is off. And since nothing looks at the capability sets yet can tell why.
> So with a split capability the task at least sees that it doesn't have
> CAP_SYS_ADMIN.
>
>> (Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
>> confused.  I even have a script that does that for reasons that I
>> consider to be utterly ludicrous.)
>
> --cap-add=3DCAP_SYS_ADMIN keeps doing exactly what it does today though?

I see it as a recursion issue. Today, I can do --cap-add=3DCAP_SYS_ADMIN
to do my one absurd Dockerfile line that needs it for nonsense
reasons.  But if the caller is running in a container whose host has
given it the split-off capabilities instead of full
--cap-add=3DCAP_SYS_ADMIN in whatever new bounding set we add, then the
code in that container can't use --cap-add=3DCAP_SYS_ADMIN, even if what
it's trying to do with it is something that would be allowed.

This is a little bit analogous to no_new_privs.  Right now a host can
run itself with no_new_privs if all its software knows how to work
correctly in that environment, but then no_new_privs leaks into all
containers, which is a problem and is what my other patchset is trying
to solve.  If we split CAP_SYS_ADMIN and fully disallow CAP_SYS_ADMIN
itself in containers, then those containers are forcibly operated in
an environment without the it they're familiar with set.

This isn't a fully fair analogy -- the host isn't trying to constrain
the container by using no_new_privs on itself, whereas the host really
is trying to constrain the container by removing, say, permission to
mount proc non-pidonly.  But with eprov the restriction only affects
container code that actually tries to do a non-pidonly mount but with
a capability split the restriction also affects container code that
uses pidonly but is unaware of the capability split.

--Andy

>
> --
