Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410179;
	b=gKuGIjid50IhwgdHU8CVkvVI2Nko/NIN4qluGmwzXFOelUYrtet+eKPjz08hEvofsDAJ
	 o8ehYRa7rNsqZWLC3QoLHSYyT3JzhBE4qeg5STnIbon7d4bEO1k33AzNz2LQWCSXoecO3
	 QtBw+WIjYY0K7dR+XgC7zlY9q+5Dl88heINpAz0Hq1AkH01YEWVnO1cWF3vABvqQsHSba
	 viLy/DY5TGbxg+o4NX8tU5C5C5tYlPY/Kev5g94VTFCqCrX1xhOSSbR6DPI/mGLVLPVvM
	 7udzjq8dgrHkjqAuFiZZP1ke5Ib+WOZurmTg8nYC7tTQ57IzDNLnvS/aXps+KD9BHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2TQ3A7gZGE+suKYfWWJlYdI1kzthJEDm9zaWk7h8ytk=;
	b=fSD81NEQT8niv+dliRTyv89jZTnfV8OyS4EoJHvHN2vmvqjg6PRbMnxj/m+kEXdeI6Fo
	 EH0EHHmKl0OOWxkSrbGeAkCxecN4vPl1zPY+qBOUtXgeBI7aiTTa13v/FUGCgi4i4J+gg
	 9/2FZ5a8y18vI+QHjpGlOQtEzDY+pPffD9ZaC2rZDHrC+TnyDPhAUv1/IwzQxYuNkwkEn
	 6G6CzHfTkIb0MHkFLPQj2Ui9grrIgp6DIkTbF3GX9ai8XdVsDcXYscgrSDrOVv2z1SyBT
	 xCMh68meepcubeHLJ08hGv3rXW6f19gNxaB8c9qNb5/l3VvhMsH0R8p4GcaMZa8TcmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="TIkuG//Y";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AC7606A334
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 18:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67AC7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=TIkuG//Y
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51d158acc6so259286966b.0
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 10:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796410177; x=1797014977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2TQ3A7gZGE+suKYfWWJlYdI1kzthJEDm9zaWk7h8ytk=;
        b=TIkuG//YG+2FUGsWvdgDmHxsCf2ecWmWKpDZd1lbpcrb4JwyuMoDNSGfUjDSPbev0E
         jX1MQH64lXpxC9U7MLTZK80Uf/8cjPQ0WtY3BCBOqhCW8ANBZ5tatg9YuMl5yOQbjTmd
         o8DIB1wx83MbdDPTz7zZRnWjTmknSU6CSdY9s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410177; x=1797014977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TQ3A7gZGE+suKYfWWJlYdI1kzthJEDm9zaWk7h8ytk=;
        b=deSWn/nKm5DFL6SN7W6Z8oALNqGkzSs98oUV8XCQ6POm/tmTHxJFj3POaDjsWpRDEn
         fq5IA2ZbZxGYEcalSB71DN64CSW1UExocifdyryMaTjH6JdeGfDUm02V5FgGUYuzwIDR
         eISLp0qJI2aqUn1fSTvskEr4EbHh1E09hPWZwIMdpujSKxq+27woxR+arMWn/4k56GZF
         5b5DPqBNunNw2CQddfotTc9Ukp5YxwpG4lB8qlv1U8N2nRdfP8ojR+VsW+ykD2VSnGeW
         z9nY4l51HLiryiDLp1zyvRa7zr3YLz4Z4urmAZGrGa4qRZrxFOH3BJeEYAQe1bMXT3b4
         niKA==
X-Forwarded-Encrypted: i=1; AL+hErGLb8zln665UnrxU79IdtkAFSNf6BM9+8ROct+F1Tux5RBXmU7hxyrTUWNqIEl+XrMJC25DNtJd2WMxuWkgJj2cqOvkCSU=@vger.kernel.org
X-Gm-Message-State: APuU4Z91REq1Ff0jE80m1esyQwMVADZsHcrSQ4hg7wUSzSVxrP3Jz7BB
	Hn7FBNMx3tuPvUtrPEzB/4xbLsln+CZgLAyBFlxsKPJTouABEOWQvvBy+djSIZqpHP2tqHeNPEl
	B/Hn6Enc=
X-Gm-Gg: AZFdTZcfVbJ8JM4tGpMa/W6+FvwScaONLatGlanX6ge5EBw905EWJM0jAUwMnC4a513
	5J1XvkNATI+ZaU7mGQVyeFZlbVmac67jaOUREyG2fIBOhBrcxrrweS3BKIJjjfRYaS4jy3tNDDX
	FhOWx80pVsLRW2gM1z43Zu5NffF7ISKfXpL0H4heBKTbazMCPqz3ymj+3G6UbJabu9Nc53W4qiy
	p+Z05uoyhkWdEzvATJmAKuENH8KXkJsNVARZ3jrMGhnTMZMTFJFn5pKTpD1KA3xibTTt7mnN568
	SFslQRTk8eolubt3TrmUdOPCxNx18v9P/bqFlccJPNM8nDOzsfFfPBhL9vTdJf+tqOOgQMlY9CI
	CxI4x2xpmbE4acQRAqJHwipncugjHIsfymvNbojET3ISD4E+YfxE/jcKj2+O3eDxlXknxjZWWqc
	2tQF5OnECpN/nYfTrtD4Na/DVh7EO6dVvk8/AY7fo2+LEfZv/Jkabe2yamQcQ0tQLsRG0HFlyEn
	KppNq/6nKRY0PsASDF15H5BwoSFNtW0o9GhqNU9DIQM5uEoD16RLQ6A7IO7a3DUyq3YxhlvEQ85
	jjn6AW+fxUbsvEFsd+MSgX/t36mIMwL/VDbGtn3wUsIcCPR9AHc5pSptYPsHCWn47oD90nvR44t
	YeQ==
X-Received: by 2002:a17:907:7294:b0:c50:750a:6a1b with SMTP id a640c23a62f3a-c526223e76fmr215091166b.29.1796410176785;
        Fri, 04 Dec 2026 10:49:36 -0800 (PST)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com. [209.85.208.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526cc094f7sm92568066b.73.2026.12.04.10.49.36
        for <linux-security-module@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:49:36 -0800 (PST)
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1715005a12.3
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 10:49:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGc0RxyBkCbudoIZSn5JKEFKoFUYhSuJgG+UXA4HKAhoPGMp7GHcaiwaCtIU4Kae0fwYK4s01b3oJUQ7jyiRsWvqAPt9ME=@vger.kernel.org
X-Received: by 2002:a05:6402:1d4d:b0:6bb:7b26:d01a with SMTP id
 4fb4d7f45d1cf-6bcc0c58c2emr1838002a12.11.1796410176063; Fri, 04 Dec 2026
 10:49:36 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203192223.1259240-1-mic@digikod.net> <CAHk-=wg23T4sgfm0EjH=TKBmfjJfJ-pLp6-fySwFRxNmPzZNhA@mail.gmail.com>
 <20261204.phoo5Ehaicoh@digikod.net>
In-Reply-To: <20261204.phoo5Ehaicoh@digikod.net>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 4 Dec 2026 10:49:19 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg2jo+Wvs407PPHTF_RuLh8_z8JhShT-fk33qDmCJ3GWQ@mail.gmail.com>
X-Gm-Features: Aa3M54quV5mo_XOv2vIFDpkf5BuAVm8PvW2JNmjo7sMNsEdzkStfg8FwERV9KSs
Message-ID: <CAHk-=wg2jo+Wvs407PPHTF_RuLh8_z8JhShT-fk33qDmCJ3GWQ@mail.gmail.com>
Subject: Re: [GIT PULL] Landlock fixes for v7.4-rc6
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Christian Brauner <brauner@kernel.org>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Lee Seong Hyeon <ihopenre@gmail.com>, Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 4 Dec 2026 at 03:20, Micka=C3=ABl Sala=C3=BCn <mic@digikod.net> wro=
te:
>
> Landlock needs to serialize TSYNC callers in each thread group without
> holding exec_update_lock across an unbounded wait [1].

Oh, I agree that exec_update_lock is a horrible lock to hold.

What I do *not* agree with is adding random LANDLOCK bits into the
core signal handler flags, naming them for some incomprehensible
landlock-only reason ("TSYNC"? WTF?) and updating them inside the
landlock code.

That's a disaster in so many ways, and I will *not* be taking code like tha=
t.

Your other patch at least looks like it has an explanation for it, and
uses names that make more sense. But I still feel like it should
actually be shown to be a generic thing. I don't see that approach
working for other users as-is, since there is no way to wait for it.
You rely on system call restart and if I read it right it seems to
busy-loop in user space.

Which is not acceptable *either* - now you're potentially just having
livelocks with user space in any realtime scheduling situation.

So I still think this whole approach is entirely broken.

I *do* agree that using exec_update_lock is *also* entirely broken,
but two brokens do not make a whole.

                    Linus
