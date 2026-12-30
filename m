Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643298;
	b=wJ0zpRmQ+8w96LGXEqpkKdemRk/TqNsOOdXRaLG1Un0QG06hcgVoEbpXCgquhd+6atsC
	 sJ09VObz1/STe6jLotiN8TihOTkxBddsDVcjp0IkPTnIV9MQUNgZxtO76WoISm4xTEK1b
	 +vkteBCfzlfC5MH+ASVMoZ8V5+3k0XkS2flBPgV9wxA5IQVu/IgRhRCSsoZcsT5sp3IgR
	 2niLpgFFEq0zOhtKsQsix4c3RCWWs1EdqVx06dLxkU0wfQXeEEhpgjOKfhdxtefmOnXET
	 K3iw2Lh1rzWD0x1up/nPLPdcZWCiuVoaReZpZmtdzoK4HukNw+cPJR0RC3t/+Wxn7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=1m8Gp12y99bcj0d46VdBkA0EjOyRdkqiwHNvzdUlENI=;
	b=KQJLWgbA+sVuw7B8nZZdktm2S7wG23EQ6PbcW22vMEZpfoWuaGEn72he7/Oy/vqzOx/M
	 tw4Zos9XGHwh9owSrmWIwkwAIP/MJEec6TQB58L4xzVpxPl5xKqVDn8rCtVmv1lp2gUGR
	 BEbtOINGhLZJKI8aSq9zE0KZJX7uXOW7ETFNE6efveJ9CIezabHMk4ZzMmzCVZ8Bh7Ft4
	 MfouYcrTPnt5KohweVu0tl20idpFbZF1+JIQjUJFoFXH2BpfRQ5Ac8YT5r416WKX0M2p7
	 Kp+IGrLU9s/uqggh9BFITrQz2fQ3NJ95OBnHv0eecraoBeIEvdbKTcZarv0stebKeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=duDxQr0e;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63395606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 15:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63395606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=duDxQr0e
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id C8D553FF44
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 15:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798643289;
	bh=1m8Gp12y99bcj0d46VdBkA0EjOyRdkqiwHNvzdUlENI=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=duDxQr0eQHAkkjPj7IzsY1olctG/OT4SQvMHuA4nhqPg5Zwg/9eUeuoDWbg44p60H
	 /kSRMZdff/X3oH3dD0KJlj4k9IkSgyFgwzbXYcPYR+SBlkXbcxMREQ6QgzM1AVhbGy
	 ffN54eVOqqU2yIxp/Q7VZmVsHOMLYYNKyydyUAKOzJI1p7dLf7HOgsRGD9T8jzZVJZ
	 8O8znLbWUhOEutHDON0DAtoHNtC1qFu08ytDyfD4O3LitqltSLnolI00hKIhRR+eDr
	 4O20yaShukoB/0nEaMe8RQZoYClluwTSESkPzBrhja5Ih7aqGDnyQ0+8dnm70GS5kj
	 cm3O2qf5brObQ==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id B1822C909E
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 15:08:09 +0000 (UTC)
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
Subject: [Build #34783543] armhf build of rdma-core 67.0~202612291532+git9ca5f9cdc~ubuntu18.04.1 in ubuntu bionic RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179864328968.1452980.13821562663175359069.launchpad@juju-98d295-prod-launchpad-51>
Date: Wed, 30 Dec 2026 15:08:09 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: 2bcf68974c9b81f01d0e26e8be01721194d6c68f


 * Source Package: rdma-core
 * Version: 67.0~202612291532+git9ca5f9cdc~ubuntu18.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 11 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34783543/+files/buildlog_ubuntu-bionic-armhf.rdma-core_67.0~202=
612291532+git9ca5f9cdc~ubuntu18.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-020
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612291532+git9ca5f9cdc~ubuntu18.04.1 in ub=
untu bionic RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
783543

You are receiving this email because you created this version of this
package.

