Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530631;
	b=afDJ5lmsWIh30GDgrZmDsRhYgiSbAR5VnMyMazppSUrNKyt+7D7Jo9VktOb9Djn65Te8
	 HCrJME4jg463vWgxSpZrG0z6w6ND+IygdAOhmqFOHf3OQzmUm/lsinVYNz5tCXgB2IAPA
	 Ol+OyedB+SReEEt829hBFNfYulFlMeE6GMP0UQkJ+sps24KwSjfhkQGe6/+IAjhEsS0f5
	 lTPpdMyosKrOyrqu2SrJxquz4OaI0k1zX3hXVZdGezzFj3D4kWdvqdPyzoP2EQOI/Zo4m
	 9+kHCbsWiWitUDgHn05dk7i6p7Fy7OhWakWQQlxDykASYg5qXySN8rqRdzbLNhAJ84Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r5b9eC414IiZMA59oNIR9OJPYhPkM41GqD47GHKpKHc=;
	b=IEjgegmhNYhDcnwSdaevo7gt0WUAR4hJsZvf62dWPyTpTvO3XTnkx2veKECio5tKGLHs
	 zMtR7BEiQkh8IEj1h6qxpvcMvaRT1Byy0Ptvf+liS9AUW4p5cUWxSmv8PnvY/hG3RpkL4
	 AqLuw7YGGKrZyh0Ml9vj3P6Ng4S34E5wna/ixBhm55jLwn15JOfCczjuZ9G9iiGJfLJ/f
	 u6rbmzlUycBqA1rmDlEJU/e8cRUoxP+LOj6JnOW01nXUkMftWd7ZyaSoTcIWpO1wbuP+P
	 wKIwCNp7zu9aPFhmH9jBdtZz4H9COUICjz/aMTo7piuieHxrLO9ekEsPvZIx9eouNXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF8GszCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43FC60A260D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF8GszCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A9F1F000DD
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530631;
	bh=r5b9eC414IiZMA59oNIR9OJPYhPkM41GqD47GHKpKHc=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=WF8GszCne2gPk7knKnt6bcuKHbhBuaMi1emJUhr7kLZHmDfyg4R6rfYzWYXfPoK0Q
	 b6Kgq/NYJTNOdyIrMdaM+MQ2e6VFjBfJwGJS/OAuf7ljDn/tH8YXMbmOC7U6qGj9T2
	 xHBvwkDXfyHdk2ylg/iVgULX5717LUzgYIhibdyDvqSAbZKBJE6TRxKN2jLw1IjP48
	 ub2b8PaSl5PAsyQNU/wuqQQUiIZS5oEw+EA3Mh2oKr9roI/0btqDbxpMD0kTSnrwdT
	 hp2J/YtkrRWtIv8maGypLMGEgneOSjr5/JyyzfzZMDEt0BtuNfx1Z3N5lnCJCpstc/
	 51+Ju5WVHBUbQ==
Message-ID: <sashiko-outbox-275854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/27] selftests/landlock: Assert audit
 initialization in fixture setups
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-10-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-10-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 18:03:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: commit message overstates negative audit_fd
  impact
--

commit ca11042a8ba0e2b11201502bb97ce11bfadb57a5
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Assert audit initialization in fixture setups

This commit replaces EXPECT_LE() and EXPECT_EQ() checks on audit
initialization in Landlock test fixture setups with ASSERT_LE() and
ASSERT_EQ().

> The audit fixtures check the result of audit_init_with_exe_filter() and
> audit_init() with EXPECT_LE() and continue with a negative audit FD
> when the initialization fails, e.g. when auditd holds the audit socket.
> Every following audit check then fails with a less useful message.

[Severity: Low]
Is this accurate for the fixtures calling audit_init_with_exe_filter()?

In kselftest_harness.h, a failed EXPECT_LE() in FIXTURE_SETUP() sets
_metadata->exit_code to KSFT_FAIL, and __TEST_F_IMPL() exits early
before running the TEST_F() body.

None of the 11 fixtures calling audit_init_with_exe_filter() make
further audit calls in FIXTURE_SETUP(), so only
FIXTURE_SETUP(audit_exec) actually continued into subsequent audit
calls with a negative audit_fd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D10
