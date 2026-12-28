Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474535;
	b=BYlhH8WgCtOJcA4XBx8EtdAl2PM7AMenkLhLozFW7OikF0hVhXT6H6jO3q2tCtXQY7TE
	 pJ5+MuDhlizvjbh0LzYczmpc8MqY0XFsmIzcmgm86hF1j/octYuQaw57SKPMyUGo97Uk3
	 lgHq7zT4JORLqjU3HxeQf8/Kfi/ohcIx/AoO6sNuzz7Yw2QQVcA7jxdLIwhcPt8MeIYme
	 pM+RbXqQX9+vkdz1h2xXpo8WQ8Vkbx1RD1iVoUkEZIlg4x4+JCfm19UzOU8+erRppD7A6
	 2B0ovuBIpvPViM94j0egypmCJSpsXACInZR67nms/3maivbjbHpshiyKDayonqxCipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=L7HxIDdq+VLCXMHpw8wLCOrfoxhv4SgdT2dWZtDGrT0=;
	b=YwssaaAG/NrLyz21/fIFRUY8JppnM5gr1YNy5QL8pp0R9K3i455Ivsc2kDXSjrIDDe2c
	 RRrdKfRyQ7B6wJ+thwRFjIipYGdyEwd+f6AimqUr7a1RxHkR/Wh/RESotXnhpUVE/7vdG
	 HHPRTFXu7mpbPoIXG1sfdB50IiMLcUa3B4w4qils097qWunU9qIAdtfxxw8empSd5Q1cZ
	 hm+x34vr25fD4qUEtgChz5fcJ8F4GtMBWuYfz7IE2qzAaM9CXvcVNbJpjEbH3BLKCsemk
	 Eye4DQR5phI5aILeRVJxgRUp+CiQQvIXCSqJYIsPh/Qzyf1Bwa41N81YZ+yAsI0PbOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=Ow14deKa;
	arc=none smtp.remote-ip=185.125.188.251
Received: from smtp-relay-services-1.canonical.com (smtp-relay-services-1.canonical.com [185.125.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4085606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 16:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4085606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=Ow14deKa
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-1.canonical.com (Postfix) with ESMTPSA id 94F843F043
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 16:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798474527;
	bh=L7HxIDdq+VLCXMHpw8wLCOrfoxhv4SgdT2dWZtDGrT0=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=Ow14deKasPuDQQu6QPQoly7nHqyLnUtZf6FM3hLTe7m2UddBT8o6Vn1EJAryUBYaM
	 WZg45SmfeEXpzacn+wiuTzoaEjSr7D16272aGAJ/jQ4fUglfXo+m1fybd8i6C4Guiu
	 282920iqnu2CiilZQRP1RP6ExGrVPLZlgTGQcX7622qQsYcBndINUsQhZCiH7jpy8b
	 pRw6XmsV+h3dxfvRF3yiQe472MIcrFP7U4K7a3dlDKNNgTSwSnii0mPRJtiE3EFFWD
	 bdHrOKN0rz2r8L4N+wAThODhs3L+ywz3mP2NIcvRB1gCMbY98ElaNHwASeTEaDNp5b
	 086oyUz6J3esw==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 89F8BC909E
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 16:15:27 +0000 (UTC)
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
Subject: [Build #34775507] armhf build of rdma-core 67.0~202612281257+git2dd43d679~ubuntu20.04.1 in ubuntu focal RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179847452747.1866717.9691955022615620879.launchpad@juju-98d295-prod-launchpad-51>
Date: Mon, 28 Dec 2026 16:15:27 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: 2c2b1c49109e41355754b078caf1e4ebf34251a7


 * Source Package: rdma-core
 * Version: 67.0~202612281257+git2dd43d679~ubuntu20.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 11 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34775507/+files/buildlog_ubuntu-focal-armhf.rdma-core_67.0~2026=
12281257+git2dd43d679~ubuntu20.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-015
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612281257+git2dd43d679~ubuntu20.04.1 in ub=
untu focal RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
775507

You are receiving this email because you created this version of this
package.

