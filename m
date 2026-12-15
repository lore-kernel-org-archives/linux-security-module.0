Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363527;
	b=q3HqhHnjy4SdNemuV94NS8cwnrn/Ql0RxDZTq0cDK3RN1lE9ODTFMmP+MxGU2X4Jee3p
	 9+ekqJBJzAmf0XMq6rJgJv2BzrCuAg3iqT9CPmEIP4TfkmcUKbCZb76iav5sIo5o39zIb
	 aF2P91UX7bBNRoBvhQ/KLBH63aOAZvzNShHwEsz3xsgE7f7+UhlYZnYCY//fDoZCoGQUF
	 6WQK3nkFZzfY0MJFc4/b5Emwsbwd42GbRNc1BBcMrbX32k07FYsvn4JrHKSIxuKyDzDD5
	 cnDji+OVrgqSJQFeoRJgVaN+B7rFFbPdwqsCGed3GNCzuyPBrYSi62hje/X5yRwGMCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tH+WnAUq7JMjTLzbZEAf0D9pFBJUYKMQ7NNlUaEQttE=;
	b=NIKSFLTfvng5Pmzn2efbnJirGxFMvvi4NELlaxR41JLIzeuFqnKMRDV78Dnqu8cnB8WL
	 gLuqz++dWsey1vei8rAHiHHm9SdmqiCv9ll6uNh2gEOU3GniKJJ7aJWtAdn7HKbwyPf0A
	 oUh4LazjZSix43Yisa8ZbJz9kwMc9y9LKnYAsH47n5gquTFGLCfK7O81VATBzPJbVgejE
	 yBmeIiuJpICao4o/gbSDobI2goZsALM8N2X06YaLhfx7qmMnRGEMPZGoTzx3Ga8PJKnQ9
	 Ws1GL3q4q5AjVuyIXhh2B13oMiiOsPTbsN1bCvia5uX2CmZNz7iLbeUfUkg9LnLja5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krcWn1xh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE08606A327
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krcWn1xh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7C21F01565
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363526;
	bh=tH+WnAUq7JMjTLzbZEAf0D9pFBJUYKMQ7NNlUaEQttE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=krcWn1xhFKt0AT5+8hB6BOzA7TDDOr5JAhd4q+iJgKhLK6X1alvd2XjsxaGZNDO3D
	 m+XDtwo6hC6gAXYJyWMshQizbg3VBFHaej2qoRKxXSCfz2tSHPXNcmMpzo2ITS86AT
	 whJFqInLCsPvaMm5bTtYJ8q5ymFTMrYEy+9POhkuaZGB8TdLdZKWqTP+D9Y/or1ntX
	 wyodxO0Cxv+r1AMowzIa4vsMDFBVhpYW3VxMtY0CdqzYChXzpZea61nwmeYFi+bZUy
	 JTxihlmDEcZk45mYZ1ZrE4HxjalJJPEyyUwteRmlQ5qQVd9SFqfVCH/mp5pt06bUBy
	 jwa89x4E5Ikmg==
Message-ID: <sashiko-outbox-271345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 01/13] fs: let F_ADD_SEALS seal open files
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-1-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-1-568b92b95aa7@bacik.io>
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
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:38:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] security: missing SELinux/Smack file_fcntl() checks for
  F_SEAL_OFD seals
- [Medium] fs: ofd_seals_may_add() bypasses set-id and user_ns
  boundaries
- [Medium] fs: f_seals placement bloats 32-bit struct file slab by 50%
- [Medium] fs: F_OFD_SEAL_ALL creates UAPI forward-compatibility hazard
- [Medium] fs: overloading F_ADD_SEALS with F_SEAL_OFD widens seccomp
  policies
--

commit 158f5f17b9ef14f15931ac8dee54cb544f327bd7
Author: Josef Bacik <josef@bacik.io>

fs: let F_ADD_SEALS seal open files

This commit adds open file description seals to struct file, controlled
through fcntl(F_ADD_SEALS) with F_SEAL_OFD set, starting with
F_OFD_SEAL_SEAL and F_OFD_SEAL_ALL.

> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index d83c3f929bc61..d3bc9c1634888 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c

[ ... ]

> @@ -555,6 +556,11 @@ static long do_fcntl(int fd, unsigned int cmd, unsig=
ned long arg,
>  		err =3D pipe_fcntl(filp, cmd, argi);
>  		break;
>  	case F_ADD_SEALS:
> +		if (arg & F_SEAL_OFD) {
> +			err =3D ofd_seals_fcntl(filp, arg);
> +			break;
> +		}
> +		fallthrough;
>  	case F_GET_SEALS:
>  		err =3D memfd_fcntl(filp, cmd, argi);
>  		break;

[Severity: Medium]
Do selinux_file_fcntl() and smack_file_fcntl() need to mediate F_ADD_SEALS
when F_SEAL_OFD is set?

Neither hook handles F_ADD_SEALS and both return 0.  Unlike memfd seals
(which require FMODE_WRITE on a memfd), F_SEAL_OFD queries and permanently
mutates file->f_seals on arbitrary O_RDONLY and O_PATH descriptors, while
ofd_seals_may_add() checks only DAC fsuid or CAP_SYS_ADMIN.

Under SELinux, a confined domain whose fd:use permission was revoked can
still query and seal the file description.  Under Smack, a read-only
same-UID domain can permanently mutate shared struct file state without
MAY_WRITE.

> @@ -582,9 +588,11 @@ static long do_fcntl(int fd, unsigned int cmd, unsig=
ned long arg,
>  	return err;
>  }
> =20
> -static int check_fcntl_cmd(unsigned cmd)
> +static int check_fcntl_cmd(unsigned int cmd, unsigned long arg)
>  {
>  	switch (cmd) {
> +	case F_ADD_SEALS:
> +		return !!(arg & F_SEAL_OFD);
>  	case F_CREATED_QUERY:
>  	case F_DUPFD:
>  	case F_DUPFD_CLOEXEC:

[Severity: Medium]
Does multiplexing OFD seals onto F_ADD_SEALS with F_SEAL_OFD widen existing
seccomp allowlists?

Existing seccomp-BPF policies that allow F_ADD_SEALS by command number assu=
me
it applies only to writable memfds.  With F_SEAL_OFD and this change to
check_fcntl_cmd(), a same-UID sandboxed child under such a policy can
permanently seal arbitrary inherited O_RDONLY, O_PATH, pipe, or socket
descriptors against its supervisor.

Using F_ADD_SEALS for read-only queries (arg =3D=3D F_SEAL_OFD) also preven=
ts
seccomp filters from allowing queries separately from mutations, gives
F_ADD_SEALS split return semantics (0 for memfd vs a seal bitmask for OFD),
and conflicts with the comment in include/uapi/linux/fcntl.h reserving bit =
31
for signed error codes.  Dedicated fcntl commands (such as F_ADD_OFD_SEALS
and F_GET_OFD_SEALS) would keep existing F_ADD_SEALS filters scoped to memf=
ds
and preserve command-based dispatch.

> diff --git a/fs/ofd_seals.c b/fs/ofd_seals.c
> new file mode 100644
> index 0000000000000..85b3e3ab56717
> --- /dev/null
> +++ b/fs/ofd_seals.c
> @@ -0,0 +1,107 @@

[ ... ]

> +/*
> + * A seal binds everybody who holds the file, so a task that was only ha=
nded
> + * the file must not be able to add one.
> + */
> +static bool ofd_seals_may_add(const struct file *file)
> +{
> +	const struct cred *opener =3D file->f_cred;
> +
> +	return uid_eq(current_fsuid(), opener->fsuid) ||
> +	       ns_capable(opener->user_ns, CAP_SYS_ADMIN);
> +}

[Severity: Medium]
Can ofd_seals_may_add() be bypassed across set-id credentials or descendant
user namespaces?

Comparing only current_fsuid() against opener->fsuid lets an unprivileged
recipient seal a file opened by a root daemon that temporarily used
setfsuid(), or by a setgid binary.  Using cred_ids_allow_control() checks
uid, euid, suid, gid, egid, and sgid together.

Because uid_eq() compares global kuid_t values without checking namespace
containment (such as in_userns()), a sandboxed task in a descendant user
namespace mapping the same host UID can also permanently seal an open file
description inherited from an ancestor namespace.

> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 0b638cb096e51..3e44bf6efa3d0 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h

[ ... ]

> @@ -1286,6 +1287,7 @@ struct file {
>  	/* --- cacheline 2 boundary (128 bytes) --- */
>  	errseq_t			f_wb_err;
>  	errseq_t			f_sb_err;
> +	unsigned int			f_seals;
>  #ifdef CONFIG_EPOLL
>  	struct hlist_head		*f_ep;
>  #endif

[Severity: Medium]
Does placing f_seals before f_ep grow the filp slab from 128 to 192 bytes on
32-bit architectures?

On 32-bit SMP with 8-byte alignment for u64/loff_t (such as ARMv7 with
CONFIG_SECURITY and CONFIG_EPOLL), struct file is 128 bytes with a 4-byte
trailing hole after the 4-byte file_ref_t f_ref.  Inserting f_seals before
f_ep creates a 4-byte alignment hole before the 8-byte-aligned f_ra union a=
nd
pushes f_ref past 128 bytes, growing struct file to 136 bytes.

Because __filp_cache uses SLAB_HWCACHE_ALIGN, that rounds up to 192 bytes on
64-byte cacheline CPUs and isolates f_ref on a third cache line.  Moving
f_seals after f_ref fills the existing 4-byte trailing hole on 32-bit while
keeping the same 184-byte size on 64-bit.

> diff --git a/include/uapi/linux/ofd_seals.h b/include/uapi/linux/ofd_seal=
s.h
> new file mode 100644
> index 0000000000000..f706662b4a3d8
> --- /dev/null
> +++ b/include/uapi/linux/ofd_seals.h
> @@ -0,0 +1,22 @@

[ ... ]

> +/* every seal that the running kernel has for this kind of file */
> +#define F_OFD_SEAL_ALL		0x0001

[Severity: Medium]
Does F_OFD_SEAL_ALL create a forward-compatibility trap for future seals?

Expanding F_OFD_SEAL_ALL to the running kernel's known mask in
file_add_seals() means unmodified userspace silently picks up every new
restriction added in later kernels, risking regressions on kernel upgrade or
freezing the set of known seals.

In addition, file_get_seals() synthesizes F_OFD_SEAL_ALL whenever all
currently known seals are set, making queried seal masks depend on the kern=
el
version and causing a mask copied from one file type to another (for exampl=
e,
from a regular file to a socket) to expand to unintended seals.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D1
