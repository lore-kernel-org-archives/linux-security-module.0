Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571855;
	b=2nmFd4mGzUYMJ8v3EEG6kZYfvrSaDNRn3VlWigNo4Wox6W0qofFx7UWx+xjApQYWu9ZE
	 3BEilcDhDNNw41itwgQDA1zUmHdWPZ1YlpBi/kXvT4rdy6Ejn41RmS1n/1zvqVpuvU3R0
	 VZAoXpAIoxB4erT8vxIA8nj4wMku5iIi+oMv8MqPVi5S22eqxWbzThh6ypdQ2Y56BQHEz
	 OeJzrS5ZLclAYKzJT+98e9cfCPGZ5YToPSZF94DSwWbH83RJN+sW7TCTcyG2chhDVQx4a
	 K4e13GshRRhAgKa6/P89Ua7wfd0ifv9XqJSiTR/ML9/H+xQ12P3TmGr/u7nyjT6mzLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject;
	bh=QFX+YcXj6zdGrIEtyZkYSbnceU4+YiUnY9X8Bdr8bk4=;
	b=nNC++d3IpwrPndv65bLr7nlF48KdCHuNwxR880BUupbwOS8FVuGmZUUOBMWq+baiYGeG
	 mN5vlRfBTLLbHPQYQxnh1bUiwTxs5IYphE5h39utgoljhaXW4dKP1hjTdXeAZfjYkdK44
	 T/CQwC6m0rrAWqR4ynoVYfdlGo0dr4PceftSRFfqPLTEGwupZgVt1a3z4QsL4Kb7waXkW
	 uM+0KWJo57Rs+9ChkWbv/6H7eL/IuIFJxW3ADKhf5zKp2+J2+Aw+djL07IqKhKjijW2ZU
	 XPrzpTDYne5KUTo2WUPf9orPJOEeoGPMkJv9uxp+c5EzE7HTug46ANEdFQblLEoXMAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IJoO5o00;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C27C606A31D
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 05:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C27C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IJoO5o00
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eafee7931so21885181cf.3
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 21:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797571854; x=1798176654; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFX+YcXj6zdGrIEtyZkYSbnceU4+YiUnY9X8Bdr8bk4=;
        b=IJoO5o00IBxqdN7dNyKGPinMFmDFZ6OkPo3HjA2Satu/Sb9AwH6SdGoXUEENFpMxdm
         4GtseuUzlMkMkWWjdKgyOBi9xLfRVM/4Sh+QwjTjwu81FGjO4DZzAfRGrG+YFztwRX7U
         knSlLM1uz0rXz9xCOgxeAStTnoXBgohaIr1h4JMmvKkTEKIy8CqQ6uYHImx+4roA5KDm
         0x3mKzMeUjnkktghQe8ZR9wyi6D7CS9za/SI5Kma6nSu88v2Vtlgm0jClPd7gC1+WeXa
         wbDg5WrSt0qqoN3Zb9Ixjhe6xJToOoNmMptS/POVXo9mFIfoz4lqBN6qeBBe0AK2X3Qu
         Bd4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571854; x=1798176654;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFX+YcXj6zdGrIEtyZkYSbnceU4+YiUnY9X8Bdr8bk4=;
        b=uJdCLiQ86av29PQeKb+QbDTSjs8YW36O1wNGHCoIRFMPnsmxzcg7dMpl5mTshi2yfe
         FVAfL6ygG0QlO7T9p0+ut26POpkF+rWbUIfPxC865SEowD9NMGLV3PwNeFeZFb13msEr
         m3tgHFGDQrx3pulSLkLoqd1AYhraqbk+LjXv0lLJ+G1gSymakEMxjSls8WANFKufcZXN
         qU92zB0si/i9dcq00WEpF/cbwHuzIxDUmH8BqszLbhVtyfnhuKOhcXNvUMv1lMdDFu5X
         18mHjJlgQ3zAPw53a+Ts1QhEjcBm0j8rsRsf6fGO0mhRa/lpI2ehB4mfUIJUDt8k754+
         Z7Tw==
X-Gm-Message-State: AB4q+uHgji9qqii1CZZ20nAVVHYPVIlswKGAscCVIOZHdG31ELgoxbvK
	uieP5M7aRaiKGFEgIR2fKLoDNnDWpwVrgIXSpcEnN3yQ/1hhP25b5Q6HrwSP09MXSw==
X-Gm-Gg: AZFdTZcjG0LzX3AImvlkYjNU/FYpx2+6IPSxUsGiESB0qzlQpaE46rXxv1Qephn4NTb
	XBrTzusipzt0R3lDDFC/HGEMQ4yqc3apEN6xR6ViNwBRsuhC67rYpTZL4UFiVeUAJ9EKw9kcTgK
	CEvAane7JY3NjFMhCQqgaOATDlsUs+qh+UNydWf7r2hnfGynUzwAQYcKJX91j34yYMXc1ZjZC/J
	ZN83NRdkVf2LxDTo0wi7t4wcQwGnfjjwz4e1gySDaFcyfS6B/CA7vygvWsiXxOqjVXY9hntkpBo
	l/XEtDG10lP5lItevnKTXiQZ9sH8U/xB5JzBZRoYfNyvfF9QsFn8g6il0XUoLtLc3yqezxmh/KL
	7LhF+OacHcmS2w26UObGxj7Zt75DLPtY9Zmp2yxkbe5XNCMYzw2+nxGXOfkBLQb43lSFmgryz50
	gO0HHKoNcIo1JgUi36WgJT0PYvcFJIY9EeqiEcpt818esMIn+67T1GjhOzeY7x6MENrT4brvzJt
	yR1VFbFo53i23TMZYJvYVoF4xcs0oIiQ/rhkyvteAdaDHgIXVAcrI/QqveeF7CsEs+KMoNY9p3q
	sY9x+OAMJB0b1l5s6NNTdMXeSz+MXhxyay5YTtXddFpustZK6KOv8ocqEIcr2qijNuQmdjGETHZ
	3OBd5ZqXGCiEI3bR26sso61AT8lzJxoT6G/ht2Psu/Yqwal3DjWACtkKbqf2v5/eb2SYA9qCNzi
	m+Y/UeZ8NQBuv7
X-Received: by 2002:a05:622a:313:b0:560:2505:b12c with SMTP id d75a77b69052e-560508e272fmr67897281cf.4.1797571854375;
        Thu, 17 Dec 2026 21:30:54 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm62535061cf.8.2026.12.17.21.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:30:53 -0800 (PST)
Date: Fri, 18 Dec 2026 00:30:53 -0500
Message-ID: <ec0057a32056bd232a327a1635ef16c5@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] lsm/lsm-pr-20261217
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Linus,

Six LSM framework patches for the Linux v7.5 merge window:

- Add an LSM hook for introspective /proc/self/mem FOLL_FORCE access

On systems configured with PROC_MEM_FORCE_ALWAYS, a process writing to
/proc/self/mem bypassed security_ptrace_access_check(), allowing
FOLL_FORCE writes to overwrite read-only executable code without EXECMEM,
EXECMOD, or PTRACE permissions.  This pull request contains patches to
refactor the /proc/$pid/mem code to store additional state, add a new
LSM hook, and provide a SELinux implementation requiring process/ptrace
permission for FOLL_FORCE access.

- Initialize the security blob for statically defined initial namespaces

The statically initialized initial namespaces bypassed __ns_common_init(),
leaving their security blob pointer set to NULL.  Add an
ns_common_init_security() helper called at the end of the LSM
initialization code to allocate their security blobs and run the
namespace_init hook, ensuring it is available for LSMs which require
per-namespace state.

- Always call the namespace_free callback in security_namespace_free()

This ensures that LSMs without per-namespace state still have their
namespace_free callbacks executed when a namespace is destroyed.  While
this is a change in behavior from the initial submission, it is consistent
with the behavior of other, similar LSM hooks.

- Remove unused lockdown audit code

Drop the LSM_AUDIT_DATA_LOCKDOWN code from the common LSM audit functions,
which have been unused since the SELinux lockdown implementation was
removed.

Paul

--
The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git
    tags/lsm-pr-20261217

for you to fetch changes up to 187dd79656e22da60ca449d4c420ee23fe81e95e:

  lsm: remove unused lockdown audit data (2026-12-09 20:45:37 -0500)

----------------------------------------------------------------
lsm/stable-7.5 PR 20261217
----------------------------------------------------------------

Cai Xinchen (1):
      lsm: remove unused lockdown audit data

Christian Brauner (1):
      lsm: always call the namespace_free callback in
         security_namespace_free()

Jann Horn (3):
      proc: refactor /proc/$pid/mem to use struct as private_data
      proc: query LSMs for introspective mem access (if
         PROC_MEM_FORCE_ALWAYS)
      selinux: require PROCESS__PTRACE for FOLL_FORCE introspection

Stephen Smalley (1):
      lsm,nscommon: initialize the security blob for the initial
         namespaces

 fs/proc/base.c                |   43 ++++++++++++++++++++++++++---
 include/linux/lsm_audit.h     |    2 -
 include/linux/lsm_hook_defs.h |    1 
 include/linux/ns_common.h     |    3 ++
 include/linux/security.h      |    7 ++++
 kernel/nscommon.c             |   49 ++++++++++++++++++++++++++++++++++
 security/lsm_audit.c          |    4 --
 security/lsm_init.c           |    4 ++
 security/security.c           |   28 +++++++++++++++++--
 security/selinux/hooks.c      |   31 +++++++++++++++++++++
 10 files changed, 158 insertions(+), 14 deletions(-)

--
paul-moore.com
