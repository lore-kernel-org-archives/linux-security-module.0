Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648265;
	b=KfOkEHE4DMl6j6viJvjqmMDjCnLc4qZxVRKRwdV0C0XJ6FN7Fq8cQ9iEzThDdl26Mqz/
	 1wdJCft7qF8k6k/UFnWKOWEmebSKMIjZ2arToaf+RV9qRavgWd0OUaLtmr10739713AmR
	 d8kjTfM4s+3SVyTHOS6PAdxocQSFyn+kB3ETfAdbzrxhuSLaDjHv4hh8imgXTjArYtFHo
	 fD0+TmVaJvqWMXkzdrYR39+bBIuyy6hRE2+gK/a8RgiTl7+CqfXeHu5KM8X6m8syL733/
	 ZrFS1w1GUVa+e65VtH3yNkWqF8CbBLWzm0IIQH+Y4hu01UpFI4AMJj5nqk4w32ijHcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=v0N016aoDFKeaCqprSl8moIqKbtciTpQVTPLtkXgWjA=;
	b=J4pZuu0SOVnJbhyA6Saf9aC37TSZej145AXf25YSoXoSxYpFdUAbqSnRmLAhYmbvncmt
	 XmFHhkPSCorqiAD/onEVikv9Z5XqpkycGUUgWUaY1mp9m6cl3gtglYYBm+5NttyMQFA6m
	 a98nrWU7USs6IH/mjEK905eC31s950lv33czmx7YFXG0oB2gOVuHDNqNINY3t9vPJFFDn
	 SgZ6QrxUrUQ+bThqVz4ZF7C8idgIieLlwvTRXCXqB5AXdUE18pQa796e/HTrFCjvljj1G
	 AvhTBu387E3+k3dt5wGH7KOLEBEKBo9KpGiwy8ft765oeK2jpCO4FnxDid5y6iVh1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv6x9PcQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7A8606A322
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 12:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv6x9PcQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4BD01F0093B
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 12:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648265;
	bh=v0N016aoDFKeaCqprSl8moIqKbtciTpQVTPLtkXgWjA=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=iv6x9PcQZ5+epCMFn/XVwD7LjAhXBHS6aXDbFaXlZ4TPGSZrQ5BGXhg4bg8BopG1b
	 MZQI+XxyGi+E8kYCzvTW3De+PpfXE3j3YTnzL7bRkcSCXc3V4aSh80wdFD4Y0U3B7l
	 S/jo7ud1MEC8UUHl4ub1DybxQ/TJPco0TioXPW+QNmWtSuQGYXwuHSjJVZ5a3VlPIg
	 RKf3gG13ioivNY6IDQ0TKeAznpfIiW4m7+G0I8XbkMhqfThFAOU2OWUuTvjosxt0uo
	 RmwXGsp9VbS30yGDm1Ug6QCtoE6TcWaqeyexAGf8eDWByWysGeTkbUFh/0B+IVIZnm
	 fVWeKsyw3ynmQ==
Message-ID: <sashiko-outbox-254075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 00/29] runfd: Staged namespace execution
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:57:44 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 29-patch series:

- Patches 1, 2, 6, 8, 9, 14, 15, 17, 18, 23, 26, and 27: no issues
  found.
- Patch 3 ("mount: Add mnt_ns_get_root()"): 1 potential issue (1 Medium)
- Patch 4 ("mount: Enforce mount_too_revealing() for foreign mntns"): 1
  potential issue (1 Medium)
- Patch 5 ("mount: Support MOVE_MOUNT_T_MNTNS in move_mount()"): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 7 ("mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS"): 3
  potential issues (2 Medium, 1 Low)
- Patch 10 ("nsproxy: Expose create_new_namespaces()"): 1 potential
  issue (1 Low)
- Patch 11 ("security: Add namespace_use hook"): 1 potential issue (1
  Medium)
- Patch 12 ("landlock: Use the common namespace use hook"): 4 potential
  issues (2 High, 2 Low)
- Patch 13 ("security: Call namespace_free hook without a securit..."):
  1 potential issue (1 Low)
- Patch 16 ("runfd: Add runfd() system call"): 2 potential issues (1
  Medium, 1 Low)
- Patch 19 ("exit: Support P_RUNFD in waitid()"): 4 potential issues (2
  Medium, 2 Low)
- Patch 20 ("signal: Support run fds in pidfd_send_signal()"): 4
  potential issues (2 Medium, 2 Low)
- Patch 21 ("fork: Support CLONE_INTO_RUNFD in clone3()"): 6 potential
  issues (3 Medium, 3 Low)
- Patch 22 ("fs: Support FSCONFIG_SET_RUNFD in fsconfig()"): 3 potential
  issues (3 Medium)
- Patch 24 ("ipc/mqueue: Implement ->set_ns() fs_context operation"): 1
  potential issue (1 High)
- Patch 25 ("security: Mediate run creation and entry"): 4 potential
  issues (3 Medium, 1 Low)
- Patch 28 ("docs: Include runfd kernel-doc in the userspace API..."): 2
  potential issues (2 Low)
- Patch 29: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 3-5, 7,
10-13, 16, 19-22, 24, 25, and 28.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org
