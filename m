Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227194;
	b=ONkbr00AZ9HORPJ4XAFX5j2x4vTzTFajrOTkGfy0umoa07iv+N/sUmLDXdl+v8I6rVkj
	 c0Nq+XZbSbXkn7vuDHI5qNhqvd3LD+v26rxPb1InCQrVwbz/AIRstDEnZKzNApHBI4jVU
	 YZWfCeJ4V4CyM1bHn+aYQsgtFR/1jLtIHdZ4fdoRD5qHT9GFaOr9vaUFm87CVDbwiKIXk
	 fVsMzrOq1wmk0AUGHNhS7HHhHKMlQ/Ba1GanWz4EI+seYCiNT8/IwMAkya1vjVOyXhQA8
	 n1tZH34+48PmGGKLEIpqHYijG6dOLMoju2ZGNC46E8/UsW28MvrjOlh/9Rbx7BQYOOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eKgadd+KOSFSj6gyaj4xA+6ZTlm6gVF/HD8N/xwRdec=;
	b=TPfh76eh+XejDcZfU5Qw0q2ez8agwNsA0DdHZWaPFtA+NLnjyBqNkVHROML5d31TDKlA
	 Q3LDA0drjuL9ja+IsotXCUpZIfSTWAEzlC447eoG5pHKln49tS8yx7lRq1F6etioNyvTY
	 Mh0vI7AsBOlUzr/a7G1iRgNJTR4/dX0kWq0EibbCYjQDA9HnGNJWIB8HVyYtLvt5DV4Ud
	 NWhciHbxtp421vs7VsG6MCGA12Q3Q+IN9WaLSI/GCeUaH7yxSuiGvXAKqvzLOUeSXHR1u
	 DgmwmqsH2KXZ7suQ4iPWx5zUE0acLg7KH3nfpz8//lmrQ64yUpAuBOF0M0URa6aRV2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBs6WrrS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F4C606A31F
	for <linux-security-module@vger.kernel.org>; Fri, 25 Dec 2026 19:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBs6WrrS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3282db206d3so4458867eec.0
        for <linux-security-module@vger.kernel.org>; Fri, 25 Dec 2026 11:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227193; x=1798831993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKgadd+KOSFSj6gyaj4xA+6ZTlm6gVF/HD8N/xwRdec=;
        b=gBs6WrrSkit/gW6voNtmVehpIwA0F59JdVYhHDUdz4EEJ9T7LfNtozdAxARv89etwY
         vu3RQUiJ/PpGl9ZT8Bg4GaTAzfKFdlxA7nKHXOsL+LVv11XaszNHkpUjLoJpkUgVxyUP
         aFqDEysOkDWfqBFxw0qnhRVw3N0d2fbkfScIah2Cn2UuMGVfdG3u/Q53Ieo3QAR7bnRI
         K0Re9mOTSNNrInvDvKS8040mOyUW+OIi4dlRvnrKYAVpR1rE+Y5wcv1c7nV11oy1dDan
         o+4njV8vFIoMP8HxqH4SzwVPGoR2UWftqY7m4PAaJj4FaJ79hvK73k8l/fWEb/zji0+c
         SAAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227193; x=1798831993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKgadd+KOSFSj6gyaj4xA+6ZTlm6gVF/HD8N/xwRdec=;
        b=WDDdaqffeUbEApWuggh9jDi6MfkFSLTIJQRAOX5VXIeh5eqAd05DQx+JGBAkq4EHnp
         Mm4r3jnlyRPoYlxA/8xlBIgkuHksnSYued5LNalqUrRakl5N34Wp60hjsLQOeOweqO+P
         AHp324WMbxWLQhJsMqlgS9b8NiKae4Z01mL0gSw+oybmQ3rfsU+L7JLwCY2N/DK0HRFP
         cAES1CJqYQPzfV/Xks7VWaYPlgdzU6EjpZL3gl6YgCQYiqHxDn7PBLGasRUl6kfEOoMy
         dERcfajtlUIvFbMq6iSlXVrROAkk3y4DfIXlxjU2zfH52pQwuFvozWrX6P59CYkUL5oD
         4goA==
X-Forwarded-Encrypted: i=1; AL+hErHv3qh/N1S5CXUbC48MNH4a7XR9z8iPc4yN8ZFKZnY9EMoQ8y0KqfXgrM7s5j5exZl9AKveJg0zm/HXHgwDLiHm+Dyhbhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzEbsFAU+gQp+mUndQSEjGNlFkHiT40S+WZYKVCcN02wXBGXAU
	/LIfDBugIEaEEFCeu5e01kYIR3rkKfauVH6BiXkQH/SwQeBW9R86fE4Bv+R199E=
X-Gm-Gg: AZFdTZdzQUiDO2uR9WMcVeFBzanFKtNRX+sIhBghzoDYzPWA/gk2LUNvyOmXkXa8kIS
	T1Q8z4/nvgkK6rg/lrWiOtVYy9T3X1yQYk49WHR3tzdSwAWjIdE0NvjmEACGz00sTNKNvFFlNgk
	gedOpMRMGt5vE5tTneJJyxGIgxw7qmU4yaCMcxGv02oFMIhMdzVLcR+2FpFXEsfYgh6jTBMUJOe
	BC6Ip5lEM27IjLnmEzxwcEz5dBSw2CL9r4zg4GjacoIfs14xxZ1V+3SN1LlKS8XiJwKIlblQM6X
	Ag3uuTgPXaW6jebYlnafOKYsbVFl7GNNmeyoHbir4bEV02eL0XYZQUlQwdJJVVjKOySBoQ2+K/I
	6evXOz6hMc698tKdOaJ5j6/V1m4Vu3oOuE67AE5SnaWZudjryBkuJkunLy4j39M5iRad0lYM+xq
	FcFESdB0bWMYtMR3BJJ9xvoUwvaUYe6rP9yqRBVFVVCNJq/m4oRmjg0ldyLJIGXe54MuNeMUU7T
	y3CcAhhYucorJXXW59vljcA/sm7aSX4puYkwl0Q+xqz4sQ/CafEV08NYGqQpouR203HMQhgA6TC
	wZxad+ffZFMdZqPFmPvd6KcnzrMZphYVX9Y1YKDaDppf0O6krLgbmWxhti0LQhglGVY+JHy1q4J
	6e+80IWumPAvj
X-Received: by 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr18630587eec.26.1798227193462;
        Fri, 25 Dec 2026 11:33:13 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15075082eec.11.2026.12.25.11.33.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:33:12 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] apparmor: fix use-after-free in find_attach() after the xattr check
Date: Sat, 26 Dec 2026 04:33:07 +0900
Message-ID: <20261225193307.970107-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a profile has xattr conditions, find_attach() takes a reference on
that profile, drops the RCU read lock and calls aa_xattrs_match(), which
can sleep. It then retakes the lock and, if ns->revision did not change,
continues the walk from profile->base.list.next.

An unchanged revision does not mean that the list position is still good:

 - ns_rmdir_op() removes a namespace and all its profiles without
   changing ns->revision.

 - aa_remove_profiles() and aa_replace_profiles() change ns->revision
   before they modify the lists. A walk that reads the revision after
   that point and sleeps while the lists are modified sees no change.

The reference keeps the current profile alive, but not the next one. When
the namespace goes away, the walk reads a freed profile. When a child
profile is inherited, __replace_profile() moves it to the list of the new
parent, so the walk continues on that list, does not find the head it
started from and uses the new parent's list head as a profile.

root removes a policy namespace with rmdir while a uid 1000 task in that
namespace executes a file on a FUSE mount, and the FUSE server delays the
getxattr reply by 2 seconds:

  BUG: KASAN: slab-use-after-free in find_attach+0xebd/0x1490
  Read of size 8 at addr ffff8881041e0538 by task exploit/78
  Call Trace:
   find_attach+0xebd/0x1490
   profile_transition+0x3c5/0x1970
   apparmor_bprm_creds_for_exec+0x11ed/0x21b0
   security_bprm_creds_for_exec+0x2d/0x40
   bprm_execve+0x3ce/0x1360
  Last potentially related work creation:
   call_rcu+0xd/0x10
   aa_label_kref+0x97/0xd0
   __remove_profile+0x4cd/0x680
   __aa_profile_list_release+0x77/0xc0
   destroy_ns.part.0+0x5b/0x410
   __aa_remove_ns+0xe4/0x1b0
   ns_rmdir_op+0x43f/0x830

After retaking the RCU read lock, check that the profile can still be
reached from the list head, and restart the walk if it cannot. If it can,
its next pointer is safe to follow for the rest of the RCU read section.

Found with an LLM-assisted code audit.

Fixes: 8c62ed27a12c ("apparmor: fix aa_xattrs_match() may sleep while holding a RCU lock")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
Tested in QEMU on 19ccdec18fd3 with KASAN: namespace rmdir,
namespace removal through .remove, and profile replacement that inherits a
child profile all crash without this patch and are quiet with it. The last
two need the revision to be read while the removal or replacement is
running. The policy had 402 and 41 top-level profiles to make that window
longer. No delay was added to the kernel. Replacing a profile in a loop
for 5 seconds while three tasks execute the matching file is quiet too,
and profiles with xattr conditions still attach only when the value
matches.

The crashes also happen with "apparmor: hold candidate profile reference
during attachment lookup" applied. That patch fixes a different problem.
This one applies with or without it.

 security/apparmor/domain.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/domain.c b/security/apparmor/domain.c
index af9e843..76f32ac 100644
--- a/security/apparmor/domain.c
+++ b/security/apparmor/domain.c
@@ -374,6 +374,32 @@ out:
 	return ret;
 }
 
+/**
+ * on_profile_list - check that a profile is still reachable from a list head
+ * @profile: profile to look for  (NOT NULL)
+ * @head: profile list to walk  (NOT NULL)
+ *
+ * After sleeping, a list position is only good if it can be reached from
+ * @head again: @profile may have been removed, or moved to another list by
+ * __replace_profile().
+ *
+ * Requires: rcu_read_lock held, and kept held while continuing from @profile
+ *
+ * Returns: true if @profile is on @head
+ */
+static bool on_profile_list(const struct aa_profile *profile,
+			    struct list_head *head)
+{
+	struct aa_profile *pos;
+
+	list_for_each_entry_rcu(pos, head, base.list) {
+		if (pos == profile)
+			return true;
+	}
+
+	return false;
+}
+
 /**
  * find_attach - do attachment search for unconfined processes
  * @path: path of file in question (NOT NULL)
@@ -441,6 +467,7 @@ restart:
 
 				if (attach->xattr_count) {
 					long rev = READ_ONCE(ns->revision);
+					bool on_list;
 
 					if (!aa_get_profile_not0(profile))
 						goto restart;
@@ -448,8 +475,9 @@ restart:
 					ret = aa_xattrs_match(path, profile,
 							      state);
 					rcu_read_lock();
+					on_list = on_profile_list(profile, head);
 					aa_put_profile(profile);
-					if (rev !=
+					if (!on_list || rev !=
 					    READ_ONCE(ns->revision))
 						/* policy changed */
 						goto restart;
-- 
2.43.0

