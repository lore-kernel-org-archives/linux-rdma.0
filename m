Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796448640;
	b=e8O0koTjYZlg9mHXeMlltWKZL+FbGD+I4qVEEA/gvb/LwwVXPFo3yLnBosMyoNyOP7AX
	 BlGxXxF8BkpKP+7EBgdKxYP2sliHPKEXRkfDkPM01Y8M3gMIKznk53a2z3C2O82Kh+qIS
	 60KHziAY4jSSnqEPEfJ7ZQlLP0CztvBDGRgtwEJrXTbVdKCu8ZINl1DaTKd4yx/jSqKEQ
	 IHTZzfTsjhaz+4XMuZPXf8tRQoAH1zN9K6Y/l25aS/HuYYQiOLQ08FZ0TPHgbj94JAeiT
	 pIubh6UdNSnL0UZHjpY+M1sK5cGLw14HfDV0o/03QbTFYd5kbpqAdRna8j4eOHfWiKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=FFvsPl6Uo7FtPE0yqJkHgdVYqKKzt6aAh/3ZQYodWVg=;
	b=GruQhmt0YNqvggiRFNdN1Q0KusyEKTYsf5Lq8sz5y+PPWqT5Ev/+AKGF6sp4/KYym4I1
	 EDi9neXMjQUewB2ytLLlHNuS4zVr1iVO+gWfJMh1Zdi/Ir072M28XOpWz72BckDCQZVrW
	 asI+bJeq06WACL6lswx7RuV+n1wsbhj22MVC28iHCU5iJWlqV0MsmvyXMrzbLO97VshUj
	 hbeoOcQ6yktO/lyXD9KTn/wJvLI0fKcfZgo1dquEes/5JWwbtuRWvN/4WkU3xhSZ3ZQui
	 ahIOVlXJNRi+Kv127EXleCs9dx4PELsmSbHgbzCJu+20vOF6/sZvPwupUEg5TBR3WpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=XXWCvd64;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FC3606A322
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 05:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FC3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=XXWCvd64
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id 43721409A2
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 05:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1796448638;
	bh=FFvsPl6Uo7FtPE0yqJkHgdVYqKKzt6aAh/3ZQYodWVg=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=XXWCvd64gQwQKnOikw4UeR/+HgJwvtcEyJODU+HGsHUU+RCsBhxAKWPB2HV62EQer
	 7Lh6lKrk1V/jkGWwvIm+84sf/i/PfZ/K75YxQxAaO1gjI4EhZMSqXyJtx+NhbRcZdX
	 a5jtYEGLLHeXx4BNksJ0zgkLNKDtrGwYvcJWMOo0bn34uCMN++zmBN67iK2gqs96yP
	 1qFXYiaZD6MfC85HR4u2BkXgWRCy5QwP9n7+L0KUxSmm3+jVohC7P//d7Bw5IC4P4X
	 fiq4k6UX5hj1kKHonIRNkXh9XcZwQDUjSUxJnb6vSXLUukepjNAs+0I2nU2MJNvW4w
	 X9l3bE0iyTj7A==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 2F9B7BDB33
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 05:30:38 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Launchpad-Message-Rationale: Creator @linux-rdma
X-Launchpad-Message-For: linux-rdma
X-Launchpad-Notification-Type: package-build-status
X-Launchpad-Archive: ~linux-rdma/ubuntu/rdma-core-daily
X-Launchpad-Build-State: FAILEDTOBUILD
X-Launchpad-Build-Component: main
X-Launchpad-Build-Arch: armhf
X-Creator-Recipient: linux-rdma@vger.kernel.org
X-Launchpad-PPA: linux-rdma-rdma-core-daily
To: Linux RDMA <linux-rdma@vger.kernel.org>
From: Launchpad Buildd System <noreply@launchpad.net>
Subject: [Build #34075768] armhf build of rdma-core 67.0~202612041858+git339d28a60~ubuntu20.04.1 in ubuntu focal RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179644863811.849574.12834988624679626221.launchpad@juju-98d295-prod-launchpad-51>
Date: Sat, 05 Dec 2026 05:30:38 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="f0ec40ff678377d166ab3b4f3cbe1631738a6d91"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: a486a96884808d5c35deabe2d79e385cbb60f332


 * Source Package: rdma-core
 * Version: 67.0~202612041858+git339d28a60~ubuntu20.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 9 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34075768/+files/buildlog_ubuntu-focal-armhf.rdma-core_67.0~2026=
12041858+git339d28a60~ubuntu20.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-067
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612041858+git339d28a60~ubuntu20.04.1 in ub=
untu focal RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
075768

You are receiving this email because you created this version of this
package.

