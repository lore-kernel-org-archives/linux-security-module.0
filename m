Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027928;
	b=II0E8RGjdCnO6OdaQPOp/oE6rT2HtNbiO5sWRHBuPVRF5K04Q2pKhGaTzqoSzGiPZU1o
	 cMSFzY+urdjDREdWTnUn/kMN4J4GSs+MNGwwiTQUJzO2HuqbI7z6NKGSebRYNWi++QosM
	 5rb1xau8Ddm2lK3rCZ8iYMQmdEVJ4rQLDDgt1YQsN6+rX+EereOhKNl4BcF5vb8IiXJ44
	 ao8tBm+Kx5a9UEmkAiVP5Uiwm/mfRUDoGERHnFMIwrT0YiYTA+zQvq0dXX1GIw25flLrh
	 1Wvzy+uFCbrYqkynAw4WVYVo2+9ALyBDXa4DHR1I496+RDUGK6cxZEUwupMDPCXQL4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject;
	bh=GWcBCgFP6Z+R6tjpqHrwWqG30SP0GwOJKZP8svAKZkE=;
	b=WHehfrxs43Uj+TITb5HEvk3n+aAYLGPMjPaz7aWQQi9fmUp1mWaL7NVien48s70/KlKm
	 PkA0lt6LhFZG4yp+QIycehkJTnVUjApTp6mtymgtHP9GQCJkkFCgtYRpmm/juJvMY1Efx
	 SMbyzy06IcY1gTePEJwMmNjvzrVFlGsBTVDepzOHSJdie72cfFWE+6jcH2QjwoQW7amjn
	 vt6C6rCLoCQscpAAbrBDQhMN6kWPnS1M+fI+iYGFtst7zYvRRvcxOesEymaK8EPC0Vy6Y
	 ZcW/O5BGQw+uF1wQdwfi8gglaoK7pSGBZTZ3J4hA8OUklzAyInFuueXwVtcX1ryU9JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=bdk9Ffqq;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDD2606A325
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 22:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDD2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=bdk9Ffqq
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c38cdd5b7so16796961cf.2
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 14:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797027927; x=1797632727; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GWcBCgFP6Z+R6tjpqHrwWqG30SP0GwOJKZP8svAKZkE=;
        b=bdk9FfqqZnBtj65FO2BLx9Roe1NICMIwxGcdkmn3sNls2cwOikMv0XvICmy8yYv63e
         XTt3K6tgXc50RWclI57k61bWsFSmrKhycdn2Ziwue7SBtuneG3Fjbd2gYkgSYHQWyyqC
         rt2gQGlQu9LofpWRLYDKBSyCvB+4FmBrr2OWvuu+eyiuJZ/lXdu4ogNo7+19XyvdCXAz
         75qEBRhd2Iy+OxU63ikJc0PSCq+T64JnFDEUBovOM18ZHmDZRw2mAxCeD7UKWA9reN7O
         lV1MQ0xFUFrlZkqxonDsnxeE4uYEJnGbXE1+t8y81QIQuGNhgvGSovlVBTIPne77X/A6
         fIjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027927; x=1797632727;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GWcBCgFP6Z+R6tjpqHrwWqG30SP0GwOJKZP8svAKZkE=;
        b=lAngA/YsipYNuEK+2rtGRTplZ+svmnXONhl6o6A1hrUUrjeNI3+rJnrcx+djr+imIO
         8ZGJIlG4kYn/IDU88dsXfaDsLtRZG+V0Mb+oGM+uYP0bixjQ6081/1swynzs8WLosHEe
         AnpzJplcstcAiolR+7sgE705Ob3P8Dl8R+LydwNtDFAT/5ZxWdmWxALybfqVPp+hIpvh
         oD0cQJhT6f1mO8bvp6haqr2DJBBqGPsFeh3UuhNx7iLAYmqjRLqtzHJVLJAZEkt1woNK
         oJCvYmkBBu84WMgJOB2rWQUomH5jBlU4Gx2//1RpmnV3O/Slsr7ngQREU3igWVPUsVMd
         bYwg==
X-Forwarded-Encrypted: i=1; AL+hErEawjJ1HM5h9msdTKU4C8lQOlpD8vC+cVFnNfdBMN9gpWm55cnr0nlViQaNOqESA3UQVa+m8FdJPK2PzEJO+ojnUDY3gtQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KqGU47WxE5k4L4LzFdyKJSNfsCzeF/pMeSZFnEi9XCNWGG5O8
	jHhvdevf3BnX/jThrIdybZsSt8EWsReUqqgwqq8YsJMygWHYaPOyNrmk3RyQFCb3UtcM36vEDO4
	vgiFp7Q==
X-Gm-Gg: AZFdTZcA3glgXBfGtDOtj9n5b5c/Mn7b72/kOjY6HdRce86Nkft6lbshhSlztG5jx+u
	2RtCUoELn2h8IPFaj/aqKRRTwX4LyQMi4ajFpcmX4qCI5lgKvHWA2LvB71sQ0SZpKQWikNv1gop
	5iUCTwqqGlq8FppDVBN6YW23a6iPZAxKfOUZCiwz8t07Nda6LxSXT+d6aolZMVp9xRRqWvSJ+AP
	qsO8LKbRIjHB9SSJiLlKoKyN36KbA89UFLuRWra4raMhKCT1eF/TFmzcFxZbsx56yiX2EwN3Rdg
	923/9RjrAkiN9iCIFGSBX8kwIsZavINqNmQzKxoOcd74O/ozgKKTuFqljh1angwR6mY0iyy98Sm
	jrTbXyopiHFW1ahHWS1CyEPVaL4T/Dj68sdhBLGjqInNEzoP7oUzwcQvxgZUFa1I9LvE+uxFXdA
	sfkJQmPWwlCZZF3CBy2xuSJBUorl8Z4Usk7jRVS49aUaZDJjE8ma86N4oOeUBCAfbZ+kV/orXrc
	zC16PwA+Jptdl9kWV2VZ7VydZoHOPkBHfUXuPGgtwenBaIXPUHgXeL/Pii2oET/RC1hqJ8uUKV9
	2sPVUjpHs38x2j4lMcbq5bv04xtQdvPYcIsL0hluj6FJdwNePgVJcyA5YBPC0ofVX4aRG+iuP/V
	lNlU5lUOLcUeintWBY3azR1ai8ujPsA==
X-Received: by 2002:ac8:5e0c:0:b0:55e:e89:9d79 with SMTP id d75a77b69052e-55e9912ebfdmr77296101cf.52.1797027926461;
        Fri, 11 Dec 2026 14:25:26 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a5636c9sm25922261cf.8.2026.12.11.14.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:25:25 -0800 (PST)
Date: Fri, 11 Dec 2026 17:25:24 -0500
Message-ID: <dbbda2dc395444b9d61ce9743eac7dc4@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] selinux/selinux-pr-20261211
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Linus,

Ten SELinux fixes for Linux v7.4-rcX:

- Fix potential concurrency problems with inode labels

KCSAN flagged a data race due to multiple inode label reads during a
single access control check.  Fix this by reading the label once and
passing the read value throughout the access control check while also
making use of READ_ONCE() and WRITE_ONCE().

- Fix overlayfs/backing-file issues with remap_file_pages()

We've recently been fixing a number of issues related to backing files
and memory mappings, this pull request adds the remap_file_pages()
syscall to the list of fixes.  We missed remap_file_pages() during
the signficant mmap()/mprotect() rework for overlayfs/backing-files
and this pull request includes two patches that apply the same basic
approach we used previously to the SELinux remap_file_pages() code path.

- Ensure AVC grants are correct across enforcing changes

It was possible for an Access Vector Cache (AVC) update to race with
a change to enforcing mode causing a bogus value to remain in the
cache after the mode change.  This fix ensures this doesn't happen
by checking the enforcing state when synchronization with a mode change
is assured.

- Ensure stale AVC updates are not cached

A change to the SELinux policy flushes the Access Vector Cache (AVC),
but in some cases it was possible for an in-flight AVC addition from
the old policy to be added to the new policy's AVC.  This pull request
includes a patch which fixes this race and ensures that all pending AVC
additions take place before the AVC is flushed for the new policy.

- Validate sockaddr lengths on connect operations

Prior to this pull request we were only verifying the sockaddr length
for TCP and SCTP operations, notably leaving UDP and RAW sockaddrs
unchecked.  We now check the sockaddr length for all socket types.

- Skip checking the creator label when comparing superblocks

The creator label check was added as part of the BPF token support,
but it proves to both be unnecessary and problematic for cases where
the same superblock is mounted under different security domains, as
can happen with NFS submounts.  The fix is to simply remove the
creator label check when comparing superblocks to avoid a "mismatch"
verdict.

- Don't lose boolean changes across policy loads

Due to the two step nature of changing SELinux policy booleans under
/sys/fs/selinux/booleans, it was possible that a policy load could upset
a boolean change and restore the previous value.  This pull request
ensures that pending boolean changes are preserved across policy loads.

- Fix interrupted string to sid label conversions during policy loads

A policy reload can interrupt converting a SELinux string label to an
internal integer/sid representation; while the code has provisions for
handling this, the code ends up mangling the string label during the
retry attempt, effectively invalidating the label.  Fix this by
restoring the string label to its original value before attempting to
retry the conversion.

- Zero initialize permission names in the dumped access vector list

Ensures that the reported access vector list properly displays undefined
slots.

Paul

--
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git
    tags/selinux-pr-20261211

for you to fetch changes up to 8dfe78633ca298f3917c927019fbdd0d6381d431:

  selinux: read the inode SID once in selinux_inode_permission()
    (2026-12-08 20:12:01 -0500)

----------------------------------------------------------------
selinux/stable-7.4 PR 20261211
----------------------------------------------------------------

Christian Göttsche (5):
      selinux: zero-initialize permission name array in masked av dump
      selinux: restore the context string on -ESTALE retry
      selinux: prevent stale AVC insertions after policy changes
      selinux: keep pending boolean values across policy loads
      selinux: do not cache permissive grants after enabling enforcing
         mode

Jiayi Zhang (1):
      selinux: read the inode SID once in selinux_inode_permission()

Petr Vaganov (1):
      selinux: fix uninit-value in selinux_socket_connect_helper()

Stephen Smalley (2):
      selinux: check FILE__MAP when rechecking remapped backing files
      selinux: do not include the creator sid as part of the superblock
         context comparison

Ziyang Guo (1):
      selinux: recheck backing files on remap_file_pages()

 security/selinux/avc.c                 |   20 ++
 security/selinux/hooks.c               |  167 +++++++++++++++++--------
 security/selinux/include/conditional.h |    2 
 security/selinux/selinuxfs.c           |   23 +++
 security/selinux/ss/services.c         |   29 +++-
 5 files changed, 186 insertions(+), 55 deletions(-)

--
paul-moore.com
