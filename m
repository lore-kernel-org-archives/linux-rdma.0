Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643213;
	b=FjjNERPGKWaKOOGhwUrgd3Tf9yGELIRl9Lv4h663WtA0uzHVlmqIsos9CWwPc5mrIo2Y
	 8KAPPTDiTih91hcOiLhWEH9kexoRbDVmSbUi06cPli6M8Zc1WMY/ewHfnHClfC3RT15u5
	 zQHOXXBemtt6pMiEPa6pG5etCkMuxSlyJu2IJ15onXXQ1WHG8DdMXy631QMrgIqdRXNPz
	 RcONMCYX4pW/YzU2NCb+CnNl8r0XkoG+eShUllg87TxluAQRzDNLcmT8FxFGJEizqv1vq
	 N9q5YDqehDYsOUowK1G1vfkpaMyxHSPzWqhrTi7B/hGRN5qdd3Rigc4NGl8LMPiIemw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643213;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=5exIJnO0g+naBRxBnGPTdok6ccY1odaGjX155BNirKM=;
	b=STcT1CbywDZftBiHiVpBRtvh2J14ZNaEwI+UILdfDLQdwUOD7PhsjuMineuYZVoDcvjo
	 y924IBzSM9q2Jlt4u5eofsCNc9PAolQgPc1DuL/uYgV6Kq9jfW46fZmUAgjqhV2UNYm5N
	 oeqYa5YlBIaGYM5fQVuYA8VBJ1hju4NV+X75LJKCTLS/3yLBm9XZBJaJI4CZot8UG1Ffj
	 EAkwFUAjkvp31FKJmDVdJf9/iBc97IZuGtTQxWdrOBjkpgvzSmR2Vjuw9UefqN86ktA4h
	 40KNp+pw0vku3nf7+uePaum++TT9Bi6eMfXIjss0X5z7bx7OL2Zu/bD77BbrQWMix/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=lkK1iQ34;
	arc=none smtp.remote-ip=185.125.188.251
Received: from smtp-relay-services-1.canonical.com (smtp-relay-services-1.canonical.com [185.125.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD96A606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 15:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD96A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=lkK1iQ34
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-1.canonical.com (Postfix) with ESMTPSA id 720EA42553
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 15:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798643211;
	bh=5exIJnO0g+naBRxBnGPTdok6ccY1odaGjX155BNirKM=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=lkK1iQ34uR4nT+uVmPdod//DwA9j99GosmvxcB6VOnvBAwS43Z43c1+wTbpufLJkM
	 4E+ARgcBHs61B8iMeQDLp7+EL4wGzUS6Me7ieVk9mvf7PJID5ODMcfPqxHEPVayYg2
	 iOVeAXSy1BCopp6/Qde4qOZyiP4zrKnP/9hgusJKgTHJu11q98XPRdvUPJnWtZIk2G
	 NQXlM4d/2Z0VKz3iHPTO+Xx3O7RjyBiREz1eNMJlbhCghjg/WSRv9Jz/tiY19kawsN
	 mms/dr6Y/XZMgfkoQ4VQ2jeTi7bk/A3OFBMoxTtTTHr13k8JAmB92A5JE0W2Yg+oLL
	 46x8wwgo5Ksow==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 53F8FC909E
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 15:06:51 +0000 (UTC)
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
Subject: [Build #34783549] armhf build of rdma-core 67.0~202612291532+git9ca5f9cdc~ubuntu20.04.1 in ubuntu focal RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179864321130.1452980.12028048551755501987.launchpad@juju-98d295-prod-launchpad-51>
Date: Wed, 30 Dec 2026 15:06:51 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: fda96c0bd63fad74ea651ec6ab1b277fd96da6c2


 * Source Package: rdma-core
 * Version: 67.0~202612291532+git9ca5f9cdc~ubuntu20.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 8 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34783549/+files/buildlog_ubuntu-focal-armhf.rdma-core_67.0~2026=
12291532+git9ca5f9cdc~ubuntu20.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-083
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612291532+git9ca5f9cdc~ubuntu20.04.1 in ub=
untu focal RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
783549

You are receiving this email because you created this version of this
package.

