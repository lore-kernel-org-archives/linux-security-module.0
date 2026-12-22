Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963512;
	b=iJ89BwYNmrR4v2Kl60wsMq9QrH6BAkt11aNjVtT2OvAAydSiA7O2mQz5ELwuGAP1iHog
	 i//dSHkLv5tlpNfmfLcLVogCNR60fHIrQzHTnujSqrPyRSRx/rrDomKD+8CaBQmjE48u6
	 +NFQdwIMMOYtlZttL8YXCoP8dAWpdxq0Le4+9HpzCX+R1A+D9UZKorjJSYvSj0IL7wEji
	 dHfgKixwX2Cm5RIt2u/tBdh/pdNuFrhyygdqUTIzHmBVGnqJgHtY1CYxPJ4GO3qjsB9Hm
	 lGUpHJ8Jkw02OgPxKiqupBdtAzLSKx/KelRqprjdXOgO/aF1KXe1+a66yRRDq4WmxMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UnJpFAKTQZ2B0ajXDuiKM7jkqmJKFXuQCfKfh3nPx7U=;
	b=xKMsHUOdRidwNlrryF6Yu49L60Ly3ugKrdDtfIzlku4/DGZD87kmqJoWcuozZ9axFY+c
	 89scVaccdDopdebAOGq7uf1AraGRs3lR4obq+4q7HJLCUk58txqgaCp4Vo62OmErO8+/y
	 gvU8z1v/ne7iBlQM62efxZKaUS1Rqk7A/Pfd69WXfbfpOYX139ZfU2O7bjd3jwIVHpXmL
	 Ppqina+0LTFindy0UYnxXzeDLB6/xIp7JFA+J/upcFIBQwTW3iKZeUsOPWdDXnu6KG8hp
	 sOvKSir9774iOlgf086Z1LwaK9ewoBVl/TnlM5zeASIV6nNMfKXun020xfGdfJk9NKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxcLgpRt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58794606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxcLgpRt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50FF1F000D9
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963512;
	bh=UnJpFAKTQZ2B0ajXDuiKM7jkqmJKFXuQCfKfh3nPx7U=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=mxcLgpRtOBJ3y/E8vEnZ1eBtgMjNZxdhpAJ3yH1wKn2lpNwRvdOig6FONt3mLQ0/c
	 15zA7AWCIlFdLiKH9lo4V204xINbxDNPffcpALelqEIW2dS5k0KP05/pcY6Gde9TY9
	 YR2YyNS8KE8kQw5ghVV+Z0CDuIhdV/S3n/UZELZL3AJjkGFJgRmXndKzmKjojLSOyS
	 TXlvYCQi3/BoE9qNUnsAN1zFDqwaldKYOOh1xvI2tq+oU2Oqt4ejnce1WaJ3SAaylk
	 ORVFsT4L/MTA79ncrk8QVOGQiod4ZVZohaUfG7pP/qTXcWbw4+NI0je08vE1q78cG6
	 bZ62MPUmn8WEQ==
Message-ID: <sashiko-outbox-284798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/7] selftests/landlock: Assert audit_count_records()
 before using its result
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-selftests-refactor-v4-2-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
 <20261222-selftests-refactor-v4-2-b1eced66ad41@gmail.com>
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
Date: Tue, 22 Dec 2026 18:18:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/landlock: ASSERT_EQ in scoped_audit.connect_to_child
  orphans child
- [Low] selftests/landlock: child ASSERT_EQ tears down audit before
  parent check
--

commit 21cd05132ff3d0b21fa2366085c2995d20d9150a
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Assert audit_count_records() before using its result

This commit converts audit_count_records() checks across the Landlock
selftests from EXPECT_EQ to ASSERT_EQ so failed calls do not read
uninitialized record counts, while keeping EXPECT_EQ with an error guard in
audit_exec.signal_and_open where child synchronization still needs to run.

> diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testin=
g/selftests/landlock/audit_test.c
> index aa46a41561fc6..df63cfb2e5da0 100644
> --- a/tools/testing/selftests/landlock/audit_test.c
> +++ b/tools/testing/selftests/landlock/audit_test.c

[ ... ]

> @@ -740,7 +740,7 @@ TEST_F(audit_flags, signal)
>  		EXPECT_EQ(EPERM, errno);
> =20
>  		/* Makes sure there is no superfluous logged records. */
> -		EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
> +		ASSERT_EQ(0, audit_count_records(self->audit_fd, &records));
>  		if (!expect_audit) {
>  			EXPECT_EQ(0, records.access);
>  		} else {

[Severity: Low]
Can this ASSERT_EQ() tear down auditing in the child before the parent
finishes checking deallocation records?

This runs inside the forked child, and audit_flags uses FIXTURE_TEARDOWN
rather than FIXTURE_TEARDOWN_PARENT.  If audit_count_records() fails,
__bail() runs audit_flags_teardown() -> audit_cleanup() in the child and
aborts before the child swaps audit filters.  The parent does not return
early after waitpid() sees the abort, so matches_log_domain_deallocated()
then runs against a disabled audit subsystem, hitting a receive timeout and
cascading EXPECT failures.

Using EXPECT_EQ(0, err) with an if (!err) guard around the record checks, as
in audit_exec.signal_and_open, would avoid the premature teardown.

[ ... ]

> diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c=
 b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
> index 33339910dce94..df41da5f2ab0b 100644
> --- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
> +++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c

[ ... ]

> @@ -432,7 +432,7 @@ TEST_F(scoped_audit, connect_to_child)
>  	}
> =20
>  	/* No other logs */
> -	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
> +	ASSERT_EQ(0, audit_count_records(self->audit_fd, &records));
>  	EXPECT_EQ(0, records.access);
> =20
>  	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));

[Severity: Low]
Does this ASSERT_EQ() orphan the forked child before waking and reaping it?

At this point the child is still blocked on pipe_parent[0] while holding the
inherited self->audit_fd.  If audit_count_records() fails, the parent aborts
before writing to pipe_parent[1] and calling waitpid(), and the harness only
kills the process group on timeout rather than SIGABRT.

FIXTURE_TEARDOWN_PARENT(scoped_audit) then runs audit_cleanup(-1, NULL)
while the child can still hold self->audit_fd open, causing AUDIT_STATUS_PID
to fail with -EEXIST and leaving audit rules and auditing enabled for later
tests.  When the aborted parent closes pipe_parent[1], the child also wakes
with EOF, fails ASSERT_EQ(), and races on the MAP_SHARED _metadata reused
across the remaining scoped_audit variants.

Using EXPECT_EQ(0, err) with an if (!err) guard around the records.access
check, like audit_exec.signal_and_open, would let the parent wake and reap
the child.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-selftests-=
refactor-v4-0-b1eced66ad41@gmail.com?part=3D2
