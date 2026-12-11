Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997558;
	b=nmMePpEm6quARmKBLkniLG0zyENqZHHsIfagkm0VdLo8GxvBxSLJuxXUYbnmEvwtqYP8
	 upDLAzsOf6OY7F4ojGDJ2JZHVU5cEIDBokHRSHMZIwZQq78xT+Xg2x6dilwyICJMfqHex
	 zJrjmi+lIVcVfsLB6cQ+9O5XeZ0DLBfMj7CGW79AUXA28fD9GVw8gSlRg19EhohVKrOqg
	 ndV3vv5lBICcLQZDb3a+d0owsO0hVgZe0eCmpT2VHF3M31OSNe7hCKG8eEKErWf1uqZIT
	 iCX7eiNlVX1HgJBKyE/Cq/7zL3agMjdMZPWOaHmF0H3OYRh6FsTgxMuyDRY3vsNA+og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997558;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Mj+8Fo8nZgqAiS8S/oZIagSOx8i1dWpUZPS5aa3yGJQ=;
	b=PeBmtL/D+vsWydNyfJHdIiu118JA5mOzCyUbRzwSg9WM7c+h8mybSJZE6F5wl4qnkZc0
	 DgAklmtgb+L6al2qejsf1Kg6EmoQl7zikpFGWbEHHG4kUqv4MdP7ArVt9l9IvB12VuSt0
	 xmddg4N6+AXA++LaMM82WSGZdzmxeWE6Q58q+F1s0MclznZZGHO8yRGVwglOGc900bWQF
	 cvnajON7D1M6teM2DphD6Xy21VYLGjz6q7s1y8+vboEvCO7cIXFA9+Lf0c5HQj6YPpn6i
	 Dmnq3wup98hU9W1G+zaBk7MF211xEkAIe+wTcTBGfoQnxnNapPYZdatU3F5Z8eDBuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6iN6ClG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB593606A31D;
	Fri, 11 Dec 2026 13:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6iN6ClG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1A1D1F0093B;
	Fri, 11 Dec 2026 13:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997558;
	bh=Mj+8Fo8nZgqAiS8S/oZIagSOx8i1dWpUZPS5aa3yGJQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=R6iN6ClGLenrl/9rLrxhdxpJqjQTYv/D1fGuZgMxb7o+eWDsrbbJeoOv14FvGtFvj
	 FCvmhjooXxlaUvFSjTDOieeHcmWtFl+PMh5t4ayb5rc8q5OhqIU2khQrT6YsJbfx2R
	 Az39VNOlI+WZIcJy4SX55VUk6T9lcSC5fbHSsaZfAb0LFifUGYcDUZcVMtPJsaABnJ
	 bRR4ajY4pI5vuEc4raawNFMiPczsdT68LRP1OVu9jE5P7GtOVHgUUMJml3kXwtSMOv
	 jg0KQ2xVxh1WgfUuQIlnAi0cSNu31+K3JwS6Zs2L8p6y1pofSTDwqcSSRfE/N/UwxE
	 Zhv58+Ak9+UMw==
From: Christian Brauner <brauner@kernel.org>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 Paul Moore <paul@paul-moore.com>, "Serge E . Hallyn" <serge@hallyn.com>, 
 James Morris <jmorris@namei.org>, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Josef Bacik <josef@toxicpanda.com>, 
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261111205814.3282968-1-bradley.morgan@linux.dev>
References: <20261111205814.3282968-1-bradley.morgan@linux.dev>
Subject: Re: [PATCH] userns: security: Inform LSMs of capability check
 during userns creation
Message-Id: <20261211-antiseptisch-umrechnen-pause-73169bd743a2@brauner>
Date: Fri, 11 Dec 2026 14:59:14 +0100
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Wed, 11 Nov 2026 20:58:14 +0000, Bradley Morgan wrote:
> Right now security_capable() gets called in create_user_ns() to snapshot
> whether the parent could setfcap, but the LSM gets zero context on where
> the check actually came from. It is the same story as setid: without a
> dedicated flag, security modules cannot tell this apart from regular
> capability checks.
> 
> Add CAP_OPT_USERNS_CREATE and pass it along from create_user_ns().
> 
> [...]

Applied to the namespace-7.5.misc branch of the vfs/vfs.git tree.
Patches in the namespace-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: namespace-7.5.misc

[1/1] userns: security: Inform LSMs of capability check during userns creation
      https://git.kernel.org/vfs/vfs/c/8db7265b44a2

