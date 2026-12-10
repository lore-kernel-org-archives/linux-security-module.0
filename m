Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911675;
	b=vlIAO6ZvR+xtVeTnD6J1BF/hNE8C5ori1KH+mAFjwf9Ub33x6lyCkOpJB5F1GE2qRcop
	 7h8GtNoHLCkNjNJt1GQZjypSYF80UoiJR0n2CnO6uiS5kyPWh8USAgS8eIR9NDIqp/a0X
	 ygok/shhOc/If8j1WPkFvm8SGl6Q0xq0lLzpryvfiEfVkH6OOrPAjF/Ne3L6vzFqQfA/J
	 Brf3e0GlghKYz73bu9mTgEDIa+BpAORUABUVNqdSfxXh4iCQahxdMVcQqyOkw1uVUadca
	 X7GqvjK2lWZ8CRq0CJjjNkV1bZr2BiLisOwfi8ZGqOSdzti29CONSY03PiYolFfxgRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
	b=a5G59/W2p0BJiAZ3XZwXMdpNqPAGzB4MG5uTutvOoLpnrAEkYijoqumkPza8lD+R17N4
	 KMeok9utyPpjg3niq939CBHtbIysSWJRqJRB+bW7BsAwL2dxvLp8DVgudInxcaMjw611s
	 +Rz7R53Ox3Q9/5KxpeM6kbQsEEWLgUEmexrZNyj76JzucollFdqw7PLYNgq863AvZGR2W
	 YQsYxECMXP9dJereG7QHNv0lmxAIkv1fwpYZpvJIX0BJ/53vKzoVUO23nT/vNvjCiJri6
	 2A8OKZIjm+1yMemSGLNL02L7L3LsJigmrq45DeTJSRtilZNN32j/WaDEBx9MOzhTA0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vco/KLV3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75938606A32F
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 14:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75938606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vco/KLV3
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b3402105b9so5110897b3.0
        for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 06:07:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796911674; cv=none;
        d=google.com; s=arc-20260327;
        b=rhY6KYMKqm2tbtmOEPwJ6hAszGuui4Q8IremYntngdC7xn+u2HIOUmHyJhhfPgwWB9
         dhMlxZHQJZHaM5Lv6er+kie1u76I6pZ09bUb6F4wZqQwr0IxdkJfhc5TPkEa459pd3C/
         Hbovcpa9aswPAizm8CP+vBz5VAdO+8qhbZaYhYFP74W1BqXBKU4mS6tEQEZ7Ofq2cJyW
         XwBSPXxaRs+7dgmhyXlN8L6B6yBh0LraPDDLS+cH+Idwykonb0gCReb9tbJBYW6kW4uM
         ERIK207HePWxXSt8yVHqcYitk9wCypCq09Ws2zxqRjOavND1hFdtTKTUB0kvgPpYLEkd
         IPJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        fh=6uC2PjlVYy2i0BsBKJm3riHGElTrH7FCQBtO5133vfw=;
        b=sfhewgGXVC8Kcftd/QE1rnIZ0QJ81TgRNrPfeUXJ92/w4wUdD6rMN9EYPmm4aRxzPb
         f3pRJ4BqkPD1jI3WOir5qeHdxTgpMoh0ftCPJekhjq44UINUwvxEHecet0MKWwOn28IR
         7Bci1asn4flWbEsUUKcaWBRjSLNsZqfcHOtQOIJ7lOMYHJjUdvtKCKS/XLgbIMeWuKH2
         cZS/C8jpL62mA9meiPHU1axp8h/pDPgQZ3klP7J6d/M5hesnxCDXTrh5wo0UOFsML4AI
         7OB8R/dXpd8+sWNt9B57+0O3RDxMtUKbmSPBnGuCIVLq0fkSL5mpMGoVt+Ox0JXOjVED
         TBEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911674; x=1797516474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=vco/KLV3zWJiRK6h2SJeGC+FVa/liriJILuKFLfMAjYUXtLGpKjglQ8CAC8Y5oML4A
         cLufWgXgaFrtZrSaKBh244II/g3tVeV6Y7hTwINuit+CDiCCC/IcXRFOMC95QgWmNAkX
         thpykcvBQ6zYL9Ct78CjzlW37SaEXpkLh/r8my2ZnNYZ+S6Oxq7M/hNa9nulWdGAceKu
         iEw+k8/4YI4d5Smk982/MTH371cTLiV3JdEmRwGt19s2E27TDTE8IHFLfZDUxMSMDCW1
         gfIGczcMsM/KXgNqNtrEYrQxf0ImR+zDs7geb7VJCYfVPDuvvQc92q99kp5IWmYPqc+R
         U2Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911674; x=1797516474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=Y7X1m0Dqdl+OmpRuxxxmlbIRbKFLoCeG6MfNKpOvlcro7i1D15wKopXQnW6ZT5DWyd
         QVMsxnt+NWZ3edmMBwAn7x9MX7WvdLgsaqlk1qcp8gGXGIgeTZasH2bsTnBtUneW6wPU
         ORFduWu+cPWobrFTLggQAmZFaaFnv+V+JS7jy4fSIQoT5uYgCGj2u2rycLpw+mrl5PET
         Lyum5x/44UO2SAUDpYxw4dstKpTSILCWSkNK8T4qjmHSBwUXk+ePG9mt+d5gwejyesA9
         mBGxK0arzAXUSGZfaRlcm2w7eaTWNYUX7UvXLeKqthgmIUn874Ph88o+3Vsn4wqzz96s
         YBNQ==
X-Forwarded-Encrypted: i=1; AL+hErGq1kMq/zMXIK9XuJK8ipiowY1RDjijf0vsXZYDeHfzIT6I2wtVt4LSywIBNio/xHbm9TDiW04N9k93PXsldPZ9C0YPlYg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Bnn/5g8Ma6iljqtodVp2gZf2vOaoV5HZUZ0DMncX+7EglPouZ
	g0niJMCifuA2RaH9OaE2V4JjEPdQK1wE5Q9UUYIRKTs7s+GKWuE/+aGONGVje+detlKIdWj79jF
	7AqtdtJ6R6LGCCtblyzSMAy4a/jUv9xs=
X-Gm-Gg: AZFdTZeyrD2LrD8sY3usyzlVwz9E48ZCO1FGmSuGkDRoBUybzr0ILJ7sNDSk9/QdReE
	LgujnKp1Xfrn0u7Y3PTfBMdD9Wfj7XG/IRVOv8i9bP2VxZDVC7TqlR7tPFerbOGhAYJxp9/fRKP
	zrDW1VOZvAX5CYOOGHKjbo1Etf+C95fXJZrb6o6SNAjXrPno7H0bGMnnnbIqz3HQhyzP5C158iX
	KPz/zL5og18P4iOmTKC5c4kHUqBuFnKveA5Yh1xH8r+S//zMKdLmODEbZRwSFwnBBVfZ54+3jMv
	BcfJfAL3t8q184nZr356vNy2nVQnXRkj811n7oqN85zeabFoqU9IzROpnKyN/22qs0TUGoYhJDq
	OBk+UkshGw8hzrqe9FeiPqEvXQMR+7bh4fSHaLQ==
X-Received: by 2002:a05:690c:e3c2:b0:8b3:90df:6264 with SMTP id
 00721157ae682-8b7358e7859mr26820457b3.1.1796911674391; Thu, 10 Dec 2026
 06:07:54 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205143944.45754-1-parri.andrea@gmail.com> <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
In-Reply-To: <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 10 Dec 2026 15:07:43 +0100
X-Gm-Features: Aa3M54py5V7Dx5Cv4pm7JncY_ANiUyU_fY0Guh9w6eS9ybDVyvggannDckmHXdg
Message-ID: <CAGn_itz6nf_LK=5PXADYESs0VqVfj9ObWQC9tNQSjsNfiB5-Ew@mail.gmail.com>
Subject: Re: [BUG] bpf: fs/xattr: bpf_set_dentry_xattr() hangs on path_link
 and on inode_getxattr from nfsd
To: Christian Brauner <brauner@kernel.org>
Cc: Andrea Parri <parri.andrea@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Jan Kara <jack@suse.cz>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Sat, Dec 05, 2026 at 03:39:43PM +0100, Andrea Parri wrote:
> > On 7.4-rc5 and next-20261204 (x86_64), a sleepable BPF LSM program that
> > calls bpf_set_dentry_xattr() hangs the calling task in the two cases
> > below.
>
> Yes, that's a known problem. I've been describing that at LSFMM, at LPC
> and on the list multiple times now. We need a generic bpf solution for
> this to annotate locking contexts meaningfully.
>
> LSM hooks are called from all kinds of contexts. Whether the inode is
> locked when a hook runs isn't a property of the hook. It depends on the
> caller:
>
> * nfsd calls vfs_getxattr() with the inode lock held shared
> * getxattr(2) calls it without
> * in path_link the source can be the very directory that filename_create(=
) just locked
> * vfs_link() never locks a directory source because it fails with EPERM b=
efore that
>
> So with a BPF program like this loaded an unprivileged user gets an
> unkillable task that holds the inode lock of a directory forever with a
> single link() call.
>
> I warned about this.
>
> IOW, any kfunc that takes the inode lock from a hook has to know the
> locking context of every caller of that hook. A static list that
> guesses it based on the hook can't do that.
>
> d_inode_locked_hooks was already wrong in the other direction which is
> what 35d442ed1f86 ("bpf: fs/xattr: don't assume the inode is locked in
> path_unlink/path_rmdir") fixed. Fixing up the list for these two cases
> just means the next report will be about the next hook.
>
> I repeat: We need a proper solution for this.
>
> These are kfuncs so we're free to restrict them!
>
> bpf_set_dentry_xattr() and bpf_remove_dentry_xattr() should only be
> callable from an explicit list of hooks where the VFS guarantees the
> locking on every path the same way bpf_fs_kfuncs_filter() already does
> it for bpf_inode_init_xattr().
>
> Everything else gets rejected at load time.
>
> Song, or someone else on the BPF side, can you please take care of this?

Daniel and I will take a look, as we need some new hooks for shirudo,
and we will need bpf_set_dentry_xattr at some point soon.

(Related, I've just sent [1] which, hopefully, avoids locking from new
hooks we add by rejecting non-read-only kfuncs from them.)

  [1] https://lore.kernel.org/linux-fsdevel/20261210140734.994655-1-a.s.pro=
topopov@gmail.com/T/#t
