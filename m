Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258276;
	b=PE+IsSu81+lotOPuadnFlqgCQw1d6n5+d9tULSJhZfIhZ5+TGIBhq1Bq4tsyBWLvPpGZ
	 4lo8esp6+XVOYmCl8okR/l3qbSb26EZnSKzqE0JSkYAR1tw8K0n8XKtdGd0ruivT7aDPH
	 e7NKNZmmoPiWnXKKXiq36Yu8EYgpjKc7BRHvS8lFx/W5V+hxcRxji/oIvCQltua8JNHAa
	 3UCnOhECtNDPzJ9kLgieCVp8ILDKLG7RX+w2g3jQITBq0BYxINftg7B3ShCKlup2H4iwF
	 Yq9B2XD7IfyKFtRvEnnlohBYZb1VOkwQ0L6xl6drApISOroZ1F0tZliDAdt90DF4EUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AE01W7aDnGBAPgfg8O4W68Dqk/sqeg3kaH1f2jB/CZw=;
	b=fQIbDKZsiKFC7+tu+1Ij2gCWLeN+oaIBvnTS1Q6RabUx4g9m7YR8EKkf62DIo1d3LoRT
	 MRU9pbG/jQGLo6NQ3V3mDSI8k6zV4cZpiKi0RVDi2JrTyWcrrU/sBumptKlwa9Hft0ANX
	 arv81pmjU486OfIXMsW2UMB63oH0ea+UFgHjk39QW3jyfqsN4eCadyVVaOWbCFo1Mb6Ms
	 9MZ4woQbU5a8DuLjO+FQONuUZ/qdA/JlDIDlJJtuUdy1G/HaZVSwpNtPTPYNt5sg54uEf
	 BF7arsqZki5TKL01bUOx7f3xDjYKFaZufSsRq5Wvsj7y4v/GkwI+hiWxSLEi9Vde2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=NU4OcSpO;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D41606A31D
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 14:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=NU4OcSpO
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id F3C443F62E
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 14:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797258273;
	bh=AE01W7aDnGBAPgfg8O4W68Dqk/sqeg3kaH1f2jB/CZw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=NU4OcSpOV+88KwP5XCaVX57jD0hCYq4XOc2wMasWAFQt4rriipFMRyr1Pbl4wYNpI
	 cdITXPxuRzm5fkTZUo5Q7R99u1oEwNTNIKMN9fYP2NtTYENvEp8DO5vav3Q0kxSyTR
	 gpqTUFr5s7Nu9Ukin2FWG7t/RBa2t2mW6H0gVshVk+7X3NWIAKr/Qq0S4Hp/XAVzzH
	 Xq8kZNwdhDVieoI0rKS1LJ5GhMBk9FrolHE2yUxd+7CvAZYYHGYZ99Xvc6y0ODYYdG
	 yvq5oTwCHWDrt8fElcJTCY1pAFCCTTRj5NrMjPl/xPcq8thAotelhcXokx8V89TTV2
	 oPSbi3IApZFIjBrBM4ciW/58prOG37Yt+Da6abrSCk/ewHaL723pG5fPPjDGUcq/KO
	 F5yIZFhz3/MEkQ7Jlb7HzRSQGxl3p3QZ9HO2HqIqgzrGOhO0pS6wuJGnsmcxgE3BQ7
	 ikvrmIzofP1cGo08kEPQ1MsLG29p1dmKPbjT8EoeNtw5o5d0Q4gpHwsID4B0/87GT3
	 fYr72OoZrHqE66HnDYffUIO7NelUAFwoFPKy3M88a+RdHeBAlfxii1N6Thz0Ay8Ig4
	 6r0RodfNBsOMWZRPzOpb7dsTHb9Lp/fiO3GtgnO4nxCJaw3Hcl/MiVGgHCG86t3xBT
	 wr5GIzb6e0RVszjSqjugICcw=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-49953abe51fso35528925e9.1
        for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 06:24:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258272; x=1797863072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AE01W7aDnGBAPgfg8O4W68Dqk/sqeg3kaH1f2jB/CZw=;
        b=hCjQo05USg8lSuIQczByAbDw4LqCczd2ctzZBJOAqd1SV1wS8ysKN4qHAsKMzMfje3
         pD0FYLGKL/LhYsyUqxLPv6+H0f6UlDV7wVAzyloe3xc78UDrn7fY7c7mePVHdE5Q86fm
         putEa5N78M+WwMJ8+4CiduxIbBi+CYE0bLoMyTQx4Zzg0ZYbSDIvRyihPXNuc3XwF/AE
         akHi/a5l32ILQIv+UVQLNnZXU1Z72P+d1hWCond9ZxqsASqzU1eKAPjBJeuv1tN6PhaS
         H5R6t1aLIrgTenMMAh+xcu2oNziSvQL72ppRvFsZXOVD3TMdET5ii6hmBpEDOcxXVnR7
         fmxQ==
X-Forwarded-Encrypted: i=1; AL+hErHYZVFAONzB4uMc7h6SRMDCLIFya0wxO+Sja2JIWUdHH1YSt33N2nf8C+M/ryZoYqxUeA5OhiyFX4I1LSX9nnqKM11KGck=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pOMVf4PQySWnNoY7HEeYXjV2XXeb0NV78iL7rSgyJed4Z1TiD
	LPAnBJBatBAJKSXfQPwKUafWaDFLAu3nxmguU+NdFkmpB5VZRSer2GsbfNihjnyz1IRLBMFHog4
	OcHGBukoxEaughEqnC5RBxTlpqMuXWR5rhaNRrVJ8/PSPbUxFrMU+brPCe4e0y6J1PxYjGAdZ9g
	N3AUJhcKROp3WQ4plxaw==
X-Gm-Gg: AZFdTZea3fCRHGvWhD3iBgzOSK2m80T+nlNKotG1h6bOMB4fLso0KCAfhIADtaMO7v6
	Xc6XszDsOG6eWmaufDjZgpoMG+NThF/rPkB/7+Ev1P6UhFyeU9ZapBjjaB3DkdNxqSfKZ1OnDt7
	3f+TNMcjRIrJDDJxiqPD5FAH4SKGatkJCeKN9p5s0P4CmnAabdDBWQNA9ddGyy8szgSz1ahJVMY
	B1Uym8wb0zJPi8fHeIBNZcjP/Jt1xfjYExqmuPLh1ABSQK2JMNBFALwi0oMbhMRmUu8bb6Mloee
	BttSMqG+K4vvRFP81tUrMoJTyaRzlTnVmcaJY74rsNrcjH6mc8BfGszAamuSOES3UnQi6ul+qO8
	EJUsT3F62urNEsu8X7Dh8kMsQoug/LuQtYmvpMMwLzRRnhU3TLBovWp7/gNymcfTbbLTqrCJC0Y
	yqM/18pE7cmeoqFOWTm3rQ39fGkD3JNq5SiErsUaBqqA+wHHfr3q9sfE/PYs3jNxCMKgYqPLBS2
	7mlx8Cseic+YyOXvg==
X-Received: by 2002:a05:600c:3e85:b0:4bc:3a74:5cd4 with SMTP id 5b1f17b1804b1-4bc3a745e7fmr76139045e9.13.1797258272267;
        Mon, 14 Dec 2026 06:24:32 -0800 (PST)
X-Received: by 2002:a05:600c:3e85:b0:4bc:3a74:5cd4 with SMTP id 5b1f17b1804b1-4bc3a745e7fmr76138385e9.13.1797258271742;
        Mon, 14 Dec 2026 06:24:31 -0800 (PST)
Received: from t-14.home (2a01cb0008832300e6c5eaeb4d301631.ipv6.abo.wanadoo.fr. [2a01:cb00:883:2300:e6c5:eaeb:4d30:1631])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm1728255e9.14.2026.12.14.06.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:24:31 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: John Johansen <john.johansen@canonical.com>,
	John Johansen <john@apparmor.net>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org
Subject: [RFC PATCH] apparmor: mediate ptrace and signals with peers confined only in a child ns
Date: Mon, 14 Dec 2026 15:24:21 +0100
Message-ID: <20261214142426.40663-1-fabrice.derepas@canonical.com>
X-Mailer: git-send-email 2.53.0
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

ptrace, signal and the io_uring credential override check match the peer
label with aa_label_match(..., inview=false, ...), which only considers
peer components in the mediating profile's own policy namespace. When
the peer has no such component, label_compound_match() sets the
permissions to allperms and aa_label_match() returns them without
consulting the policy.

So a profile's ptrace and signal rules are not applied to a peer whose
label lies entirely in a child policy namespace, such as ":ns:profile"
with no component in the parent namespace. A confined task can trace or
signal such a peer even if its profile has no rule allowing it, or has
an explicit deny rule, and its tracedby and receive rules do not
constrain such a peer either. Nor can a rule name such a peer: the
namespace-qualified match in match_component() is never reached for it.
A tracer controls its tracee, so a task that can trace such a peer can
use the peer's permissions, which may be wider than its own.

The opposite direction has the same gap: a profile in the child
namespace gets allperms for a peer with no component in its view, such
as a parent-namespace task, unconfined or not. A task confined only by
such a profile can therefore trace a same-uid unconfined task and act
with its permissions. This patch does not change that direction.

A label of this kind results from a change_profile or change_onexec into
the namespace by an unconfined task (one with CAP_MAC_OVERRIDE, or any
unconfined task while kernel.apparmor_restrict_unprivileged_unconfined
is 0, the mainline default), or by a profile with an explicit
change_profile rule for the target. LXC, LXD and Incus stack the
namespace onto a parent-namespace profile ("profile//&:ns:..."), so
their labels keep an in-scope component and are not affected. The draft
AppArmor wiki page on combining stacking and namespaces lists "label A
communicating with :ns1:B" as a case where permission is denied.

When no peer component is in scope, match the components that are in
view instead, namespace-qualified as match_component() already does. A
parent-namespace profile then mediates a peer confined only in a child
namespace, and can allow it with a rule such as
"ptrace (trace) peer=:ns:profile,". This closes only the
parent-to-child direction: a peer with no component in view, for
example a parent-namespace task seen from a child-namespace profile,
still gets allperms as before.

Found with AWP (https://github.com/canonical/awp) using the
Common Criteria driver (--driver cc). AWP drives the Frama-C
analyzer; the analysis, the fix and this changelog were prepared
with AI assistance (Claude Opus 5.5).

Fixes: 290f458a4f16 ("apparmor: allow ptrace checks to be finer grained than just capability")
Fixes: cd1dbf76b23d ("apparmor: add the ability to mediate signals")
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---

Notes:
    Hello John, Georgia,

    This is an RFC because it changes long-standing behaviour and I am not
    sure which semantics you intend. Please do not apply it until the
    design question below is settled. The questions come first, then the
    preconditions, the severity and the testing.

    Design question: 796c146fa6c8 ("apparmor: split xxx_in_ns into its two
    separate semantic use cases") says mediation is done on the profiles in
    scope, and the draft wiki page on combining stacking and namespaces
    says stacks that share no namespace are denied. This patch does
    neither: the parent-namespace profile mediates by view, so policy can
    still allow the peer by name. If you prefer to deny, or consider
    scope-only matching intended here, please say so.

    The child-to-parent direction is left for you to decide: a profile in
    the child namespace still does not mediate a peer that has no component
    in its view (for example a parent-namespace task, unconfined or not).
    Denying that case would also deny parent-namespace tasks, such as an
    unconfined init, that signal stacked container tasks today. Should it
    be denied, or handled another way?

    af_unix matches peers differently again, and this patch does not touch
    it: profile_peer_perm() iterates the peer's components in the peer's
    own deepest namespace and matches them by bare name. In a separate QEMU
    run of v7.4-rc6, a root-namespace profile with "unix (connect, send,
    receive) peer=(label=srv)," could connect over an abstract socket to
    peers labelled ":X:srv" and "root_p//&:X:srv", while its "signal (send)
    peer=srv," rule denied the stacked peer. A peer labelled
    "srv//&:X:other" was refused over unix, and a rule naming ":X:srv"
    never matched. Should the semantics you choose here apply to af_unix as
    well?

    The denial records added by this patch print the peer as "---",
    because the ptrace and signal audit callbacks print the peer without
    FLAG_VIEW_SUBNS, so the log does not show which peer a rule is needed
    for. Should a follow-up pass FLAG_VIEW_SUBNS in the ptrace and signal
    audit callbacks?

    I am not asking for a stable backport: policies that relied on the old
    behaviour may need a new rule (for example a peer labelled
    ":X:unconfined" now needs a rule naming it with its namespace).

    Preconditions: namespace X and its profiles must be loaded by a policy
    admin (CAP_MAC_ADMIN). A confined task cannot create a ":X:q" task
    itself without a change_profile rule for it; a task with that label and
    the same uid must already exist, or the confined task needs
    CAP_SYS_PTRACE. Yama ptrace_scope >= 1 also blocks the attach unless
    the target is a descendant; signals are not affected by Yama. With
    kernel.apparmor_restrict_unprivileged_unconfined set to 1 (Ubuntu's
    default), a change_onexec by an unprivileged unconfined task gives
    "unconfined//&:X:q" (seen on v7.4-rc6), which is mediated through the
    root component; done by root it still gives ":X:q".

    Severity: a confinement bypass that depends on a deployment that uses
    pure child-namespace labels. I know of no mainstream tool that creates
    them by default (aa-exec -p ':ns:profile' does when run by root, or by
    an unprivileged unconfined task with the sysctl at 0; systemd
    AppArmorProfile=':ns:profile' was not tested). I consider it outside
    the guarantees listed in Documentation/process/threat-model.rst, hence
    this public RFC.

    Testing: v7.4-rc6 (292ac9b693fa) was built with and without this patch
    and booted in QEMU (TCG) with a busybox initramfs and apparmor_parser;
    all test tasks ran as the same unprivileged uid, with no Yama. Child
    namespace X holds profiles q and qs. Without the patch, a
    root-namespace profile with no ptrace or signal rules could attach to
    and signal tasks labelled ":X:q" and ":X:qs"; with it, both are denied.
    A peer labelled "Rs//&:X:q" is denied before and after. With the patch,
    a profile with "ptrace (read, trace) peer=:X:q," and "signal (send)
    peer=:X:q," is allowed against ":X:q" and denied against ":X:qs".
    Unconfined tasks tracing or signalling child-namespace and stacked
    tasks behave as before. In the other direction, a task confined only
    by ":X:qs" could attach to a same-uid unconfined task with and without
    the patch. The io_uring override_creds check uses the same function
    and changes the same way; it was not exercised. An explicit deny rule
    was not tested; it follows from the source, since allperms is returned
    before any rule is read.
    
    The reproducer and the full result table go separately to the AppArmor
    maintainers only, as Documentation/process/security-bugs.rst asks.

 security/apparmor/label.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/security/apparmor/label.c b/security/apparmor/label.c
index fd6726233..e7ab100a2 100644
--- a/security/apparmor/label.c
+++ b/security/apparmor/label.c
@@ -1428,6 +1428,21 @@ static int label_components_match(const struct aa_profile *profile,
 	return DFA_NOMATCH;
 }
 
+/* true if any component of @label is in @profile's own namespace */
+static bool label_in_scope(const struct aa_profile *profile,
+			   struct aa_label *label)
+{
+	struct aa_profile *tp;
+	struct label_it i;
+
+	label_for_each(i, label, tp) {
+		if (aa_ns_visible(profile->ns, tp->ns, false))
+			return true;
+	}
+
+	return false;
+}
+
 /**
  * aa_label_match - do a multi-component label match
  * @profile: profile to match against (NOT NULL)
@@ -1444,8 +1459,18 @@ int aa_label_match(const struct aa_profile *profile, struct aa_ruleset *rules,
 		   struct aa_label *label, aa_state_t state, bool inview,
 		   u32 request, struct aa_perms *perms)
 {
-	aa_state_t tmp = label_compound_match(profile, rules, label, state,
-					      inview, request, perms);
+	aa_state_t tmp;
+
+	/*
+	 * A label with no component in scope would otherwise get allperms.
+	 * Match the components in view (ns qualified) instead, so that a
+	 * profile still mediates a peer confined only in a child namespace.
+	 */
+	if (!inview && !label_in_scope(profile, label))
+		inview = true;
+
+	tmp = label_compound_match(profile, rules, label, state, inview,
+				   request, perms);
 	if ((perms->allow & request) == request)
 		return tmp;
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

