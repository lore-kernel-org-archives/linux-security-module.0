Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796170158;
	b=5aAX08LI8rHRAYDspQIIJ9eoRChPSxt30dzRDHi49ZtP9Dmnmi/KBNE5X1f2vp6RPrQN
	 ceXqIvVaoJU5qjmpJJCuHgOqT+jPBrY902d9m/OqUdLGbN2YaOTLbDn4z0YjxxDbc89V1
	 YDETcp+4lSuN+N7b5Cqb5sFtpofLTCG4oqk+imeAi3aWRKCFP32OEPkOZ6+vlAXWib0Jl
	 6Ju5WzSNHgp9aiCza7scX//DrWBjAdMLue89rfVDfpvJ2xmmWqTFwqcX+j/c6j3PfxX71
	 wDAXenlE0Ia+vuDzXxY+Pg/4dOWXr7OQWyklkvc3RbvranSag1iHeDy4u+rYfh5bNFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
	b=YhB1uLYnb81tq2TZk0nPPD2def4nZiZi9v/YP2tjP4hgmkNLoo7Ke7F2gBzXvl8t9KcW
	 DsCWse4bUkcKtMJabPEpFmMUS2/iAdXb8UucQ5sU+6uG3Fi+uHuHF8YgDcK4wf3zSlDzf
	 fHYEn2AO3do1axi8uQ/4hQJ8h75FVw1W9cSg4d3RhD7mlsCIdkQUgZptMdtotb82idGSS
	 GVSCo/uWqNoKiAkVuaNiVrAZx9i6KZQEyHrOFmDLGoR+JX7sP8UZr5G7FI/D39kCU4TRS
	 DejLle2EHFuhFcyGfW6ZuP9ZtPKXilTrlKIanZeQjDmM3t/xt9IUxAKIDSwLU5Ty2qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762F2606A31A
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 00:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 762F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cded697ba49so2201086a12.1
        for <linux-security-module@vger.kernel.org>; Tue, 01 Dec 2026 16:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796170157; cv=none;
        d=google.com; s=arc-20260327;
        b=RQXZDTMWf9tylsFKnZ4VbcW/V+HnlgZYGKLSdyB2KuOQg/EXyEJuaIu9uwgBXo2A9G
         9U0xVN6ubfQ4t0GbR7SLI6Wffj3jdtXEQPS+767EixrEsVmn/YBBh12SlGDgfjPg2QLM
         RFbVEFDf8eYlyDQTOL/2wbi74Akh+BeL6D1ZXFD52Unh66WMZBzEe+3Yyegtq4kla9iG
         sne2zpo6aUKNZjroFpgft5SoV/f79Qe/PB7ToHdikj7eHsiWpp279krQY7aa6iRvxd1U
         7vU9+5BRf8sfP3kDh6QZwcpVxrPQqV6BBt/O54nE1/h+bM+x/eXjCWCVT0nzusqI9d2D
         Ttqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        fh=jtpiujz7ds7TPvybO0Tosto/ZVcvuuzaX3LBwtBe2yE=;
        b=rFTghOys/HlqRxskUvR0joOPMPDLJSCBSn2osYRYz33fhQOVdXOj0CsNJh5i7mIHjU
         pfTeHMdUKq6bGyYLIL0kEUjEgNtZDdzxX/v8xCYWJenGz2bSrMZvY2vtB43vNRiQ+H6J
         e9EFAeZq+G4W0Xus2HzI+tAKX+gmIyMPiahcCTbp0vG08Wr+QcshCgrTPbLD2HUw415F
         DJ4nUlJcPqzuJcyPibdsWJuWcotlvjhr5nreQ65utu3+AEWL2dzuFaZv/SlpYNokeTEH
         xODA6EpbLG2kHRUqRqvafUIAs+P7/CZmkoFpzmnVC4QlVkngRn9oWkhg0hL23/jDrNyU
         yYEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796170157; x=1796774957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=APMG7U5ttnU1ETjmeXf5nQpYW4dhpbwXi1hqYuiR/Su1c7RqVr4cjxGUiTjvJJWSQ8
         UxlsDuHB3CwwWf0clAgHqnyx1gFgEfwCEFdbXxaieehuU9kRva+mWg9baVMLyvnr4x4q
         rCul4Z35jc9SScWtVHdAzRUjpqe4AoJDFhLet/4hNrWqYQqNQKGLXjd/gmhEpbEzJgyP
         mzCV+tofcgrlqnqIxXdTFmMVPec3mhlyqhvWBKH357CGDCp4jI0qOD90yokLVScD32Km
         WZLgOJRnP6KjBoFeVptZRm6PidfJoi8AKZFMBRKwXnpyN4MMFkurkoewYZcgZX66dEcU
         WEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170157; x=1796774957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=MZSyz1Yo8MQgeVWUjFJq8DKMhk/PuC67lSVsmw5NQ7c3LU3QsaNz+biksQgurRSQk7
         GguaZX2ZYFLbCJpw9zZEdapBfy+4KV/UXEUiE9e0UggB2U9280yvoeUElS7KjYjn0DBL
         ZAZW+qQDuu2ZORagUYPQ/qR9XPaxNEJaJRlhwWPVgnBdiFTszvvchOkLWAPvahgegQNk
         6SdQOKPRSZC68c9bHs2dq/uK0h7jqre5D76yn/eFXHg9w4Hn72bVtPEGPNxfgOJstXQW
         qZkw+Q9aAgffyLPMdDCbHztlnU6A0dwmgh4nQwN+nEhkjk48yvXsBUNE/pEjp/SavKmp
         0TkA==
X-Forwarded-Encrypted: i=1; AL+hErEjKEHT3l5lWc8xrKdM80ER+VX4FLhDuL4wr0QZM0LQPlpIRwuaqsC22Ux31UboqciylcsCqYEgOMVLOkMkUtlaizcLyvc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CFXBXF2EluBK8KtzWPdRPJTLYFNKWZrdI1YFXJmW/lqQN4s6w
	z1BQfcF6haNvVmCOrQnKt0uGKDKSTTulcdlkXaP20ayvmT8h7Nzu3DA91fqcb5P5h6HYIaRR/G2
	U3XZJDFK7jG3Jz1thxf96RKGkk09X998bPOoC9rEa
X-Gm-Gg: AZFdTZdCRczcT9EA8GbvF74fowtdc/aRL3U2L5OARFg3hJagUqKWMV3QnWfqKRsgt95
	nPJW7h4EQhbG2nNDPA6VG2jM/tbhXbXzEm9fXYSx//wata8VCZ0Lr6GE5Hcw17VJYs8f8ezuSd/
	13XtHwboaCZrBvz9gsVmZNTZ1rd86cHvxfHPSACK4crkfD/98Iy8PsgRKI/VLI+KNzD5vM48Km6
	PPPFQukzRBUWdKSADvpJuCfQp0QSv+2QDQh8pqWdaeBb3wjyfxWxsh0x34Tb4vKfcFs2McCjvL9
	3F/yUzUlo1xwk5B7yku76yuOD6T0NHONo5XT2AuOPMLs+3Of9H35iaXC9+1suMNCJPEYvEa84aE
	jT4hWo8r2U9ZKUv9ybeE86A/IhFLIeWwBMWFsOdXPtWJ9ZLf3ePhobdvGHQYDSjEF2uPOluupbU
	lSNmizanpbrCfr9w==
X-Received: by 2002:a17:90b:4b85:b0:3b0:96b4:ceb7 with SMTP id
 98e67ed59e1d1-3b41c7c2384mr39523306a91.8.1796170156684; Tue, 01 Dec 2026
 16:09:16 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-work-exec-update_lock-v1-11-e489035395b8@kernel.org> <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
In-Reply-To: <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 19:09:05 -0500
X-Gm-Features: Aa3M54qyPay8QCCB4uzKqa9VeProNDBx1Y_Jb57-rotGOC3Czujre5K1kYLbi_A
Message-ID: <CAHC9VhRzqXoZfVV63Feag1h6qG+m69+HHXV_8DKbXP29OP+mkw@mail.gmail.com>
Subject: Re: [PATCH RFC 11/19] selinux: revalidate inherited files before
 taking exec_update_lock
To: brauner@kernel.org
Cc: bot+bpf-ci@kernel.org, jannh@google.com, torvalds@linux-foundation.org, 
	linux-fsdevel@vger.kernel.org, acme@kernel.org, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	selinux@vger.kernel.org, kees@kernel.org, linux-mm@kvack.org, 
	linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
	david@kernel.org, stable@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
	daniel@iogearbox.net, martin.lau@kernel.org, eddyz87@gmail.com, 
	yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 6:49=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > selinux: revalidate inherited files before taking exec_update_lock
>
> TL;DR: Moving flush_unauthorized_files() earlier changes the comm logged =
in
> SELinux AVC denials to the pre-exec name instead of the new program's; as=
ks
> whether that is intended and, if so, to note it in the commit message.
>
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
>
> [ ... ]
>
> > +/*
> > + * Close files for which the new task SID is not authorized. Called be=
fore
> > + * exec_update_lock is taken as closing files may block in the filesys=
tem.
> > + */
> > +static void selinux_bprm_revalidate_files(const struct linux_binprm *b=
prm)
> > +{
> > +     const struct cred_security_struct *new_crsec =3D selinux_cred(bpr=
m->cred);
> > +
> > +     if (new_crsec->sid =3D=3D new_crsec->osid)
> > +             return;
> > +
> > +     flush_unauthorized_files(bprm->cred, current->files);
> > +}
>
> Moving this call changes what the resulting AVC denial records contain.
> Denials from flush_unauthorized_files() go through match_file() ->
> file_has_perm() -> avc_has_perm() and are formatted by
> dump_common_audit_data(), which logs the program name from current->comm:
>
>     audit_log_format(ab, " pid=3D%d comm=3D", task_tgid_nr(current));
>     audit_log_untrustedstring(ab, get_task_comm(comm, current));
>
> Previously this ran from selinux_bprm_committing_creds() in
> begin_new_exec(), after __set_task_comm(me, kbasename(bprm->filename), tr=
ue),
> so the record carried the new program's comm together with the new
> scontext.
>
> The new hook is called right after close_cloexec_files(), well before
> __set_task_comm(), so a denial for a revoked fd or controlling tty now
> reports the pre-exec comm (for a fork+exec, the parent's name such as "sh=
")
> while scontext is already the new domain.

While the "comm=3D" field in the audit record isn't a perfect tool, in
practice it proves to be rather useful and changing this behavior will
likely confuse users and admins.  We really need to make sure that
current->comm is set to the new value prior to calling into the new
LSM hook.

--=20
paul-moore.com
