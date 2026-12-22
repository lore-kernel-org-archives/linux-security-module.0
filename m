Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926597;
	b=P3lncwlFhrt+ZrH7AXdB3xcLlufyFIsTSPX5G/jUrblAtlCt16ugRzAvyEj06+pd5khr
	 /T8gQtonSOK1Jrj9+xBsKiqExmc9NKs+8XTkVbboJr7vNp4emWHMh7v4XrcB0TtBdraMT
	 OexSmzRzHOAA87NHu2SsQuLOB/+HWSUHGklccBeMMsbyaPyYTmxMYdWwza2OMFxsDDPqG
	 u1jxiC4PA7jK336HrYQdF8V4vow1zfsOLvp8QweH5QlXbgMcSzcxtQphS8dXrKlL4pwt4
	 m771UeHHyOug69qwdHTmLkHKqH0yeFyYOL778P05WkhCwryEDB1N8qgvIw5IY4XQ2Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3SrkjlDUo3txdCj0v7VcFPmE2nhx7IJ5msnGsD6tzcg=;
	b=n3u7CWUJYNq0w9mx7er+ME1IrXjt5a3rogLp8jLRudARPgA3B5m1qwoPBqfpHDv/CCp4
	 /qkgKX2BGb4a2bP9GVU+amKN8hoas6O6daJ9qSHG71geGLvQ4EiQSS/x8lR+OPKv2wbeS
	 mP7xEIemEzwN6ojSuGZXrjKA0Wf+kDR99tfB1FPxHTZiBYToKjwmWV7iDxCLh2/D7QvGt
	 UIL80NGRV7OAoyhwHtiaWF8pHMsmrCoxSRo63RQWHR2aImnbzuhLQB82TRTzwCgQRopSo
	 l0f7QmM1HXqQO40KRr2eacESuPYnMvVweBqTG7pQ14e4DckICn388SwgYK8cIubPvgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLwelfhs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F25606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 08:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLwelfhs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44B01F000D9
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 08:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926597;
	bh=3SrkjlDUo3txdCj0v7VcFPmE2nhx7IJ5msnGsD6tzcg=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=gLwelfhsb4hr8XRY8ZJHdrvbLiiMPTz3jN20UIh9siLejCaOyQSU10sTms5MzSrzM
	 fL7JjYQ/O97f1nlhxLCYNo/rMzEodeqFFmRI/updU1Ebrgb3VpaRoUonS/aw21+Ptf
	 IBwJxpUELuEUk4oSiJbicesTzJrk7nKdwXxEHchihbXDKTeWWMBRPYNT+aBZgysHUP
	 zlzy+E5YsOiX6579M6Q0izdXCzCgZnBGBb4BfydoH9i0iwyjn1K2h6rMZcRu53lr+2
	 lrTRwFpzpVJsjO8AbkxOq6mnUxD0X/zqw0WkUQRJlqrHl0r+6faKZ1erJpoHWI//LB
	 4RsdY/g4zdWmA==
Message-ID: <sashiko-outbox-283954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/4] lsm,landlock: add a hook for leaving a
 namespace without joining another
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-null-mount-namespace-v1-2-72d42cfeb1f9@Obsidian.Systems>
References: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
 <20261222-null-mount-namespace-v1-2-72d42cfeb1f9@Obsidian.Systems>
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
Date: Tue, 22 Dec 2026 08:03:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] landlock: tracepoint docs omit namespace_id=3D0 for null namespace
  entry
--

commit 9cd7e77e1f849a487ba1f27a978802f8b2dbd464
Author: John Ericson <mail@JohnEricson.me>

lsm,landlock: add a hook for leaving a namespace without joining another

This commit adds the namespace_install_null LSM hook and implements it in
Landlock to mediate setns() calls that leave a namespace without joining
another, logging denials with a namespace ID of 0.

> diff --git a/Documentation/admin-guide/LSM/landlock.rst b/Documentation/a=
dmin-guide/LSM/landlock.rst
> index a79912e8a684c..bf12d54053006 100644
> --- a/Documentation/admin-guide/LSM/landlock.rst
> +++ b/Documentation/admin-guide/LSM/landlock.rst
> @@ -78,7 +78,8 @@ AUDIT_LANDLOCK_ACCESS
>            ``CLONE_NEW*`` bitmask), and ``namespace_id`` identifies the n=
amespace
>            object.  For a denied creation, the new namespace never becomes
>            reachable, so its ID is not directly visible from user space. =
 For a
> -          denied entry, this is the exact existing target ID.
> +          denied entry, this is the exact existing target ID, or 0 if the
> +          caller tried to leave its namespace without joining another on=
e.
> =20
>      **capability.*** - Capability restrictions (ABI 12+):
>          - capability.use - Capability use was denied;

[Severity: Low]
Should Documentation/trace/events-landlock.rst and the kernel-doc for
landlock_deny_permission_namespace in include/trace/events/landlock.h also
document namespace_id=3D0 for leaving a namespace?

hook_namespace_install_null() calls check_ns_type() with ns_id=3D0 and
LANDLOCK_REQUEST_NAMESPACE_ENTER, so landlock_trace_denial() emits
trace_landlock_deny_permission_namespace() with namespace_op=3Denter and
namespace_id=3D0.

Documentation/trace/events-landlock.rst still states unconditionally that
namespace_id is the exact existing target ID for a denied entry, and the
@namespace_id comment in include/trace/events/landlock.h only mentions the
denied-creation case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-null-mount=
-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems?part=3D2
