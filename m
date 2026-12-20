Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777536;
	b=OLSBbnaUabU8t/FykAjDk3qrKuCUFe5QT73rz5239ALedqw9C3DadO7mYCstnYD0wsV/
	 QlPpOyI3Y/EKVBvCXUjv5Zpi3zzhfHUm5DEHmjz/HiNC3D8yqmg22UHWzWMNv8svgtKgO
	 6L7q2ZNd/grNGBqlDMzyQoS3pxZfe8aj4ynfTpR1GYWbGHwhchwM19ssXsIyDJlL/X6qX
	 s+FU/A/PzMx9WhNk/A4YQCyNT5uQnJF+xLGnoDIMsnztYQwev4gep1cdFkKuJNB8aGJTy
	 MmtUOIPu1gf0xiB78VQU3e6fAmy6TQNnUwhnPSwYFOhqzG7OLnrIE4xN1dXP3tdOAfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=3NmlpsHUPFtoh3L2muIrGaEc/vWFzyRfQ7+X7Qfm1tI=;
	b=ao+v0FNcyJXAX9MzJa6nDHt8Rg2uOKECebPaCmFivhHPJoMfWo9N4AEtMS7u/R4cUHag
	 /ugZhpH2ipNrUnuTgiOqmciUSc7in0R2MKh8s0R23dRdurna06tmN7/InJzgflzfgdtLa
	 RqTpiruVpOcvkX5XT90d/lVpBaNoijH/HGDDtQgU3Qv7JnX8Ofq9IFH/bjdmgltgKQFF1
	 0u/qcnW4WnKbalUfPuEcuGB6i5XjwZ1+tlBVCccb8xvOLDAH67Y4aRaEXSQiUmU8KBTnk
	 28ugQ8cVu/4g95h8zTaE6CoH3Qb/38Q7/1aV4kzn6bBR1B7i3S/NY6QYDtuAfuXoi/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=cdCcjPTS;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E6F606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=cdCcjPTS
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id 110C6401AB
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1797777528;
	bh=3NmlpsHUPFtoh3L2muIrGaEc/vWFzyRfQ7+X7Qfm1tI=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=cdCcjPTSksaiuZhZuZG7aYsDUy4KUyDh8iMppHl+5j8NmrnKravFD6nzYMKymQ9Pj
	 +VYC+vKIvPYGUNsNS6SGQJbrg82gcnSjhjL2LTIe3jrTgfjp3BU5C4z1wg41MstUWN
	 +lZWJsWFtTwwwcbGG+kmTLwU3MgmO+OU0r5aOf5TdFj34Yj3hSmfpmIKbXZweWaqIb
	 5XigDQp4rVRXhHDwpjs95V1zMAp8Ptfnk8uaJpw3eqQ5Kzgxy2sFAV7T9pjY2PLH9A
	 Q/YaaBE3R4Yt0gxHl1H9JapBAj+GDSBIcLWobOH3obs9tIFdyndeqwWl9kYxR4oqYx
	 rpsYFXSJzBHQw==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 02529BD894
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:38:48 +0000 (UTC)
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
Subject: [Build #34736389] armhf build of rdma-core 67.0~202612201316+git8d7d5aab1~ubuntu20.04.1 in ubuntu focal RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179777752794.345879.6965610877912181214.launchpad@juju-98d295-prod-launchpad-51>
Date: Sun, 20 Dec 2026 14:38:47 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="44e4c115ebd285b1a699609fb573427d64593d81"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: ec6df55f81f0955dc62e2073c2a33a3a40528db9


 * Source Package: rdma-core
 * Version: 67.0~202612201316+git8d7d5aab1~ubuntu20.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 5 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34736389/+files/buildlog_ubuntu-focal-armhf.rdma-core_67.0~2026=
12201316+git8d7d5aab1~ubuntu20.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-024
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612201316+git8d7d5aab1~ubuntu20.04.1 in ub=
untu focal RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
736389

You are receiving this email because you created this version of this
package.

