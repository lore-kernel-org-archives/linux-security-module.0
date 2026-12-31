Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740720;
	b=Oo+qVqfwO2RD1KCGPCruyKwOJz94BFZakZSoX/BRb9O61dS+M5qXZDAPdEjd1sLS6FJk
	 pzdXsedwL4/bw95EDBTtKzvo/anycX4RknHY5++wSn7rLWk6n1KnHXASKI1CQAyK7c1ju
	 EF/EAX7WjeMEM3lsyqbM376jYZlaM8eINjRcGF0J0yvjXTVhzYzLVbu1okpkg67W5dG2n
	 Kw7MShWwAaqMvNb6BICviWqNnA7oyU3CmLdKkmAbA1kkkoM3hpKeZD6cbRQbzfUGy+UnM
	 63LQdFi9gYa6blVtslgiZ41UCLxbfSCWC9riAtU8Anh5//5h9m1Lwv2YcTF11p5k86A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:From:
	 In-Reply-To:Cc:Date:Message-Id:References:To:X-Mailer;
	bh=x4WBLE4fhcxjumG5qHyf2QZi1UYeXFFPCqP5na0nWXQ=;
	b=26Pb25CVTubPOtRhFg2SANBjJP8iAoCvxsBtw7XMPs8BCh8L3E/klR8LaliEcmx9cDqW
	 5FBDZaofLFMXY13F7R59Jcs/PrbPMKJjYwon3m4dudEIKJc7LDsSphur1jFwi8Ymnsj6X
	 b1ew5741GmsJhVQOQn9Bfa2zJ4x29CdRzezMVpQGGN5L5XDdqBzO9MpypkoV5TOtnBOUL
	 Lyix1zCQcetxdYEIQAZQIwF4QAeWkWDR23cKwmooP6ma2PqM2MOginOV/YraXaHlnb2oz
	 trPZXOqFfnxQLITxSrRPvBSCIwr79xE2tcyHBGfruezGoff4+44y9kGEcJzRJDsbmKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J2djUwfT;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6DC606A31F
	for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 18:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J2djUwfT
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-5279dbc0db5so1711616fac.3
        for <linux-security-module@vger.kernel.org>; Thu, 31 Dec 2026 10:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1798740719; x=1799345519; darn=vger.kernel.org;
        h=to:references:message-id:date:cc:in-reply-to:from:subject
         :mime-version:content-transfer-encoding:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4WBLE4fhcxjumG5qHyf2QZi1UYeXFFPCqP5na0nWXQ=;
        b=J2djUwfTm5lgUJC527A5UKEs3bZ2Rz6yRuCNaJPIYQXm8/CnDgXTZZuIEAWqMzm0Vk
         INTmU6BY7V/XqawoNclsdexdltKpD4rJSw1a9s20YqXoApPAMycO2eS4Y2S/ZRbwRVn3
         /NXF1uX8u3kIU0o/Iiuijzei819nIUw/BvomHMEVp4BiM/eVI4s94rDW8WeQ3TIsB7Pi
         fjrJpDZqgQsFzWwbNni+fYxDCHibrP43O4PqdPwCX/++1jAsm0uLSyYuqwXLDB1vSLD+
         Lyx31Mn/VkPHTef8ETjj/t7HXJ151pzc5fzwwbtUS34dKeE4xF4KMkYrYdtoKJC5Nnxc
         g3TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798740719; x=1799345519;
        h=to:references:message-id:date:cc:in-reply-to:from:subject
         :mime-version:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4WBLE4fhcxjumG5qHyf2QZi1UYeXFFPCqP5na0nWXQ=;
        b=s9WxBnuk5ImX29jGi6ccxqsF4gOmrbCjcCc1YolXwOjoozCgtYRdw8gJt6xxYecey4
         WMgq9mybYvY/x3GIvoBiNNBdZiYLbvKUOc5VlrMeklwv22q+0vRjcxdFPCDEgQ0rGxV0
         ZCUONAgmKxr3NMKtoEtj8S0VfvdRUQhRZ50NcwUyvrkBChfjjFk04kkf6rsCjweCGFqa
         x4zbwEdTJmatDSJiVxgl1Jy1eRGIb7nNzMZygSAQMIjIe43+PwW0O2cg+wUhyEZvPYox
         ArlryQoEqDhInD2OuZ2FrqPexSeMxZxPjo+yoKsOnpe/fNq7qtLf41gk96gtm8gE/76i
         5nyg==
X-Forwarded-Encrypted: i=1; AL+hErEYOiPwPmr4V5c3bpwd91A7+ADd20xkrjW5v4XhAAW5hH5vhOgrJ3dXG5FG2LjS7zq+WylNlYGB+icoaE1nT8fip6rZw2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGitVk8O9/jbBMgezutjUTS7GKTs9Kd6zB7wIIVVV4bUMMo8IIh
	SV2e0PJao3TdXI7hR7nWZ+SUC1SDT6G3JJKRiq4PoF0q1RQ+2EszsYxP+4EzwpGPcw==
X-Gm-Gg: AZFdTZdX7CwMs6QGFGPZLWZOMvSPRvySrS4+LFBPkTTpgeVMnhCa+M6nVDCsj2PpyC/
	5xFisl1dwn2d8uMzrXQekU589GHEWEw/GEQZjL4cOcYOObaHRBVXEh6i54wdEYkpYi0tWdpkOWg
	oTKAops6Yo7SNViKFWy1VzzOxY6h1gGXehicXD/NfJY7X1SnjtqocqyUdfRshPBaqlItXyHVg19
	SSi3eFXoDS4Trs7hnvqurJMHB0BqkeJBaMKlZN0D1Utu0M8ZeKRBbU2w/vN/DB/bOu/PVJShm/t
	+Geyvqm/x3XcO9zRLU8DVNX5EaxmjGY2pC4dzD1Uys3hB63VXGWj/xvU0wuyBaYSdmvjiV8frub
	rxjWhbrT8VRNB+buSPyxLZEeExPGYlifr8yyFKkgzys4osyscrJTK9sb92/elFaR89QKsMpsFDY
	xYFs1/KMVxgzumMCfDLmJWtsHNQRWao7fm2nmZp/IvaCkqOwX55lGa/pvV7ilN0OJfOpTunLkd0
	yRDiwoKbpPQoPOXIMLvbsFDIrGQKftt4U3OhaI1v3eeN7fYx7Yp83JmCIegGj5Fh3IqmlfHTwTL
	/7J+94gbniWIJslWEuBsHp21iVDZ1sUp9/y3GguW1kFHtFbcn1qQghcYvDJ78KR5exH65PIl7P4
	eUXUy
X-Received: by 2002:a05:6871:8781:b0:4b3:fa81:e2bc with SMTP id 586e51a60fabf-51a716f5581mr24007202fac.4.1798740718573;
        Thu, 31 Dec 2026 10:11:58 -0800 (PST)
Received: from smtpclient.apple ([172.58.167.242])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5290ea024a9sm14312690fac.13.2026.12.31.10.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:11:57 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
From: Andy Lutomirski <luto@amacapital.net>
In-Reply-To: <d9c3b55f6f9f7f8ab9b1ac992ec58b82fdfe3924.camel@HansenPartnership.com>
Cc: Andy Lutomirski <luto@kernel.org>, Josef Bacik <josef@bacik.io>,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
 Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>,
 Sarai Aleksa <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Eric Dumazet <eric.dumazet@gmail.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Abeni Paolo <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 12:11:40 -0600
Message-Id: <925A8842-D565-46E8-B554-7081DEA326D4@amacapital.net>
References: <d9c3b55f6f9f7f8ab9b1ac992ec58b82fdfe3924.camel@HansenPartnership.com>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
X-Mailer: iPhone Mail (24B156)



> On Dec 31, 2026, at 11:38=E2=80=AFAM, James Bottomley <James.Bottomley@han=
senpartnership.com> wrote:
> =EF=BB=BFOn Thu, 2026-12-31 at 10:52 -0600, Andy Lutomirski wrote:
>>=20
>>> On Dec 31, 2026, at 9:20=E2=80=AFAM, James Bottomley
>>> <James.Bottomley@hansenpartnership.com> wrote:
>>> =EF=BB=BFOn Wed, 2026-12-16 at 12:31 -0800, Andy Lutomirski wrote:
>>>> On Wed, Dec 16, 2026 at 12:20=E2=80=AFPM Josef Bacik <josef@bacik.io>
>>>> wrote:
>>> [...]
>>>>> - Only the process that opened a file can seal it now, instead
>>>>> of everybody with the same uid.  Otherwise a child could use it
>>>>> against its parent (G=C3=BCnther).
>>>> I continue to think that this is problematic.  And I still kind
>>>> of think the best solution is to make sealing be an open/reopen-
>>>> time operation instead of something that one does to an existing
>>>> OFD.
>>> For container managers that's not going to work because a container
>>> manager likely wants to do privileged operations on the fd before
>>> sealing it and passing it on to the container (say
>>> creation/modification of configuration or attestation data and
>>> passing it on read only).  If the system only trusts the container
>>> manager so far, the latter may only have the bare fd to work with
>>> and so might not have enough access to reopen ... unless we add
>>> some kind of new O_REOPEN flag to openat that actually does a
>>> reopen of the underlying struct file*.
>>=20
>> That=E2=80=99s more or less what I meant.  Imagine a syscall like
>> reopen_sealed(fd, seals, =E2=80=A6).  It opens a new OFD referring to the=

>> same underlying object but with seals attached.
>=20
> Well, sys_dup<n> does that but it installs a new fd with the same
> underlying file object.  What you want is a new fd with a new struct
> file pointing at the same object as the original.  There are marginal
> uses for this outside sealing (like a process wanting two fd's with
> separate offsets into a file) so I suppose adding an O_DUP (instead of
> O_REOPEN) would cover this.

Yes, although I=E2=80=99m not convinced that shoving it into openat is bette=
r than having a new API.

>=20
>> Windows has had DuplicateHandle, which does approximately this, since
>> the early days of NT.  I grew up programming on Win32, and this is
>> one of the things that I thought Windows did much better than Linux.
>>=20
>> FWIW, Windows has handles that have privilege masks, and multiple
>> differently privileged handles can refer to the same opened file
>> (called FILE_OBJECT).  We could do this too - put our =E2=80=9Cseals=E2=80=
=9D or
>> privilege on the fd, cloexec-style, instead of on the struct file.
>=20
> Struct file has no uniqueness requirements.  If a process does two
> opens of the same file, it will get two struct file objects (with two
> different fds).
>=20
>> In fact, I like that idea. I think we will also want bits like on on
>> cwd, root, and the results of path-lookup operations that never
>> create a struct file (all the syscalls that look up a path and do
>> something like readlink, chmod, etc).  Having a privilege mask that=E2=80=
=99s
>> an independent object as opposed to a field in struct file might give
>> a cleaner implementation.
>=20
> Well fd is an integer in table pointing to a structure (currently
> struct file), so what you're suggesting is effectively splitting struct
> file in two.  I suppose we're sort of already accepted this by adding
> the close on exec bitmap; however, I don't really see the benefit of
> the split since we can do everything you want with a unitary struct
> file.  If we really could save resources by having a light and heavy
> version of the split where most ops only needed the light version,
> perhaps that would be more appealing.

I think the file position thing is a bit silly, and it seems mire legit to w=
ant to grant partial access to an already open file without sharing the posi=
tion than to so with the position shared.

I=E2=80=99m actually thinking of the split for a different reason: we have l=
ots of struct files where the interesting bit is the file and not the inode o=
r where the inode doesn=E2=80=99t really want extra struct files.  Off the t=
op of my head, anon_inode, chardevs and sockets are all in this category.

In principle, the entire network stack could learn to accept multiple struct=
 files for the same socket, but that would be a big, nasty change. Similarly=
, maybe we could teach eventfd, etc to have multiple files sharing ->private=
_data.  I suppose, in the LLM era, it=E2=80=99s not entirely implausible tha=
t this rewrite could happen=E2=80=A6

But none of that would solve the file-less case. Imagine we had:

struct objprivs;

And all these new bits live in there. We could associate objprivs with cwd, r=
oot, and our choice of struct file or an fd or a file-light thingy.  At leas=
t if we keep them out of struct file then we can have a nice, non-confusing w=
ay to handle sockets, files and cwd.  I really don=E2=80=99t want to see an A=
PI where you look up an object and you get back a struct file * and an objpr=
ivs and there is another file->objprivs that you=E2=80=99re supposed to igno=
re.

>=20
>> Sometimes a good way to design something is to find an existing
>> system that already did it well :)
>=20
> Heh, I'll tell my colleagues that ... they like to hear about Windows
> doing stuff better than=20

I could give a longer list :)  I can also give a big list of things that Win=
dows does worse.

> Regards,
>=20
> James
