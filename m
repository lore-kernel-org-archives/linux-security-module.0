Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067097;
	b=TefX+14dtr+LH6UEbc8y+TfhbKr/cmo4dtEJj9MF083+H/5ABbw6kcziARVENFO7cdpv
	 lQZFvbaMVD0WLwTp22cs1QqcYmRDsGM0BvJWXq5uZcsRrnri8i+3ohd7JXrY8bq67vLKT
	 TV+c680nelfP4gIFHFW212G8gSiYXRiwRyaEQFIvecRP1mD8ljmLGfPXMCYTMoExTLxhg
	 fO6Vpw94Mfib1OnpoNyf4/TljguueCMfHMVxaQ9uZQ26ebCN0fpjb9ak8VdnKBYwKwezx
	 GU7BYF5ZQDYNNFBOVjpMlncpRyFNTopDbsezJYN4uYEKvVckwsGTCYW9VVWmYK5iP4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
	b=zPnUcjYTfP2UCvBz8P9CG6AFUDxX2Dvp4hLrhAWTeUdl+Av27ushMYdvveCdWXhY5uZU
	 2Yhy3FO3xy6gP187GNIggs0E03zHJxMQ0qjok+ZA0xm/CCNRS69dXH4BeI3v32rMogzd1
	 An2Po+fbFivJjLqvLl0Ira94wiVtdklR/FHKHYWhYQu3C0ICahBTDZhiiigVcQVcfZeId
	 mm5xCeipZvN0UaH+Wg0wrWV8E8JQWiX4ADRQ+gpwJ3JY/ODhIhlL8Ikqtb9SYRtFgJ6CU
	 pwkulNM552X04QfjcMrf/d1V6/SRAx7KihkyOP5GTS8iBiznOaPtVd/sy8zTlg8q9Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7632D606A32C
	for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7632D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db3a48dc6so13156848d50.3
        for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 11:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067096; cv=none;
        d=google.com; s=arc-20260327;
        b=rdihHGyMOLfVFdT60QYdDcWAE5qM4E6AFY7iahaWI5Ff6RIG19OU2DsgD1m+L2vezj
         F9M5KPp9sTuL5nHh9lRm+hxy4p71rvXJNSSv4IzJ9eHrc1G29UNTVvg1KaqSNygitrW+
         icl1vuHlUPQQQS0kqtsUtoyvgP/H3DPriVe+kcRtr+nmIN6SMxP79wJJSX6wFf/bGP/B
         UPJqIIH/lqd8xdDMFyhbzjhW+WHEYaO1j3zKrfqgoq/MBrM1i+8ITCuA+6s/VC4se1Bz
         qTeaGLdUwAbBUl6UX7GXvsibSZVIWzqM4NjCmpJRZrEsEWfFDHW1C5zdoF9w+FxSD36U
         rsIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        fh=X0x6dP16KK1X7tgHOP5Zc1JI5jeJVJyLdkSu8Yr862Q=;
        b=rQdrbHvSEkBSa6qtna0JkVDD2w4kzrM2VK4WcDSbVkiz+NNPox/2wB+qMSLdERVa9g
         BhJALfLx2whrgvs2ci96MdmJJWtOAeelj7ouRZU0RLzY1U4tcLBu5Pil7JavSm2/94iI
         ujNNiT+PhT47eTtDYnmyzcHCEXMI+OVe/QKeGScTbn9gpX+sGdPhSwso3KgW3QSxyHYc
         iYwEUvCG7OsFMSCGszIsNugdoPXLuY+oOV9YToOkC+c+/3sNpb/Yh0f5ULHVrfa+Q8Zk
         aQ7TDWg5te5k/Y26gJsoW8GMI9zK9QMWztAag0nHdtTJf3JgeDhw7aSOyKyMqKex58DB
         CoBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796067096; x=1796671896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=PEuEelGyXhdRAar8PDfzmPiPpttUiLyIHdESDupTaUaL5FSCegYgYm2BXuecJnMctm
         19aIV3rP4VzftmgFgClKDsH4WZUzlmNdQgdj4xR8ehwuNNAhdIoEBES162etW3e8+N8f
         X75z/JYcBT6QlRW+LcSjPkKatHc+u8TYj7dqjZ9A/1llGxLN/9jzDbxb2ttnvIpDQxc3
         DyAnJKlxFjB4tk+NtX+j8ayDn+nSSjLA1SDTRfcUA0Pqz8NdjKrvBxKeCtsp4S0YXcKF
         D4q3rkRrj8mLH2ph3PSjS++d0ANH8jzgBRxF5+Tj5uNGlMZUiXOBHxHxRI7yR9MfunPG
         KRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067096; x=1796671896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=t8xuCtWGeRVSs64h02WjRUI2yRjUdV/StFWhqwC/SQTDX/Ct9YLU/f+yhhiwbGypXR
         jAuQMdd4NLqohMGwSRFgrwFsCzPw9MyR1DLdizeTftfi1xz8KuwfAs2Njh9QLYtl8kek
         KzEE0J3rXfBYJuWEjCsOhnk+/sHbaLXw0WrwWUqo6rzB/D2AjCuNYsuNHG0ZRJMFg0wV
         U9+D6g+bEZEprPHhQ6WvB9nk+yDs25pEhNDscFFO7enzig9T+fO7muPU5XHvmGqA3qCY
         IJ5T5KCv+DePoBPJJ/Kw16wc93JGFDhSqCE+auPC8P4Y/kDmu9nPi4SOY3c1JarF5xcg
         0t1g==
X-Forwarded-Encrypted: i=1; AL+hErHawC0jiTZlofZGHq4JCeuMJHebRIUG4+3faQDO/TUWnYNh2XysUcE8ThF1XhKQ+RFarz46tIEF5EiP9JQ3IvcNApdXjzE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J4QgS1XHC9yKNmGTvirKXwPchmmvDRSKM0Fft1AtOsGhUpH+U
	z1dKiZAFZr1QVlkWCOWxAGGXwPysu3BJeNX7exkxDImrPAi6v0EH5aQoRPiQX3lbEiRPJNY8T/V
	Oh57iaXxYhpL9tMi9roCd+U/9frWWoNAPKJeHB768
X-Gm-Gg: AZFdTZeWIyEufig6YHHeugNnwQ9Ze5Zh/RFRFOYgwjgfNbDPZt86GVnQn8XquhPAv4d
	P3P7wOgdgFxuzrRxtvK15ZMcvc+T00Vf+TGG+Piy3qeYrYng2j7iPMsfI18pNwqMBW+N/5UzfMV
	HE71KRYb9iRTmzwLmtzgljNLDYo6QuyPPJLDbI5eLSIPYfCHieI6MQLdyTiKyyFOjr9Sak6kVtK
	Jf4lNdU6r7yg6W6Du5a7KnKX5LTasz0Oh7UJAL+NVdn1QlKoRW9IR902iwPNBfKiR/qBciUMjGU
	s2dUZy5iiEXEjSxbzqfGwurqOQLN3CdO1UdcwrwMDSrcziWVZFOeyQvMV9j0HLlVpTmYynGC++t
	gkkhIqZgBvPKOdxLik4QE4WYw0j2TpNTkIqMu
X-Received: by 2002:a05:690e:1444:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-67df43f279cmr12117246d50.30.1796067096469; Mon, 30 Nov 2026
 11:31:36 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 11:31:23 -0800
X-Gm-Features: Aa3M54rj6RGojO49SgiXSP_2-zkb2g5ubFsZHJUbtaW9Pa2HF2zEsbJU30zucG0
Message-ID: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
Subject: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com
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
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> But I really really want to merge CLONE_NO_NNP. But please call it
> CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
> it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
> going to be confusing.

I agree on the name.

I looked at the code.  I think that the core functionality would be
quite straightforward (like ten minutes total writing the patch and
some more to test it a bit).  But there are two messes:

- apparmor has this thing:

commit 9fcf78cca198600b27c44b4e50f00f8af3927f17
Author: John Johansen <john.johansen@canonical.com>
Date:   Sun Oct 8 18:26:19 2017 -0700

    apparmor: update domain transitions that are subsets of confinement at =
nnp

    Domain transition so far have been largely blocked by no new privs,
    unless the transition has been provably a subset of the previous
    confinement. There was a couple problems with the previous
    implementations,

I'm concerned that the whole mechanism is unsound with CLONE_CLEAR_NNP:

1. ctx->nnp is a single label, but in a CLONE_CLEAR_NNP world it's
possible for a task to set nnp more than once and to have labels that
are not logically subsets of each other at the times of both
enablements.

2. As noted by the comments in the code, it fails to actually capture
the enablement of nnp -- it captures the first exec after enabling
nnp.  But one could set nnp, then set a malicious seccomp policy, then
CLONE_CLEAR_NNP, and then exec and change labels, thus compromising
the new label (but only scoped to a new userns).

I'm honestly not convinced that #1 is an actual problem.  #2 is,
although it's arguably a fixable bug in the code.

One solution to both would be to disallow CLONE_CLEAR_NNP by an
apparmor-confined task.  Maybe this is a good enough solution to make
CLONE_CLEAR_NNP useful.


selinux: The logic seems to all be in check_nnp_nosuid and its call
sites in selinux_bprm_creds_for_exec.  This has a similar issue to
apparmor's but without the exec complication.  A malicious confined
task can set nnp, set a malicious seccomp policy, unshare and clear
nnp, and then compromise a label where the policy did not intend to
grant permission to transition to that label under nnp conditions.


The problem is that my proposed apparmor solution doesn't apply
cleanly to selinux, as there is no kernel-level concept of an
"unconfined" domain as far as I know.  There is a "permissive" domain,
but I don't think existing policies use it for the unconfined domain.


Anyway, here's a concrete proposal:

We add a new LSM hook clear_nnp.  The logic that one may only use it
when unsharing userns goes outside LSM (because there is nothing in
the hook that indicates that userns is being unshared, so it can't go
in commoncap).  Apparmor implements it by only allowing unconfined
tasks to do it (and apparmor devs are welcome to change this policy if
it becomes useful).  selinux adds an actual new policy
PROCESS2__CLEAR_NNP.

Open question for selinux experts: does this need a policycap at all
or is the handle_unknown mechanism adequate? Should the existing
selinux_policycap_nnp_nosuid_transition be checked?

--Andy
