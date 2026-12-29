Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556748;
	b=GTN3V+XM7r0W0JFAsv9FrVK1zpF02R6OwpGawcnyp02ok9nT6Y7jSyCJYUwgTJZgLjFC
	 598zmHQmbj2Gu7EGfHtZUqGWK2bQZDrZhSc0KldaGDd97EfOQPg8VgfbvcTzdpZje03xF
	 fl/mBYfxdVZACaHVqvMh7yq436HBkeI+eULCscWeEGe8EbAn2ctaQ5UAw2vIw9BFJPcTt
	 lydrI+XyE37r/1ZA/qrjpyzAZCLuviSQhNH37caRparTskhZ5YINeAhQ2MTvftDfqmpIN
	 AvhYycIXhb+k7oyvUBiPlwp9Bz001pgCmtitHMsfY0lDQdXLpgzi7E4m8XD/WCIrlRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=LNg4cbrUorRM03pGhaDW6ln+6XBstV8n3HL918D9TkA=;
	b=4Nt6gI6pKm00BoMkSCGN7bhj8KSXa6EvdmEGINBM3KmDxQqagAj1kIe7sUXeHWsNztdG
	 yHpkvEi1crlgsyP7VhXWJ6DxioXm1gViZM6H3qe4Oj7j5uIecyEaPaN4octt5zRWY3jkY
	 nTcS5xgE7yNLBVzFgBMMcutf0EglBZIL6SBrKnL/UnvMAqI36+crWo5Wyg1ktgiAtvlRf
	 7TGIwCaCUZQZaQwyPbJ9r9NNm/PZaPhkhfKhHSevtWgc8AFqmtHHXy2EkhB4uYNTzEi8T
	 Ffo+2j1my3dfa/8/ZjyMoIJ0jnP5tytfMODRyo8UtGpKQahPzCWBWKLGBorP/K4HwUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=PZdV5LoJ;
	arc=none smtp.remote-ip=185.125.188.251
Received: from smtp-relay-services-1.canonical.com (smtp-relay-services-1.canonical.com [185.125.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B79606A335
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 15:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B79606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=PZdV5LoJ
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-1.canonical.com (Postfix) with ESMTPSA id 04C513F412
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 15:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798556746;
	bh=LNg4cbrUorRM03pGhaDW6ln+6XBstV8n3HL918D9TkA=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=PZdV5LoJYpg5dj7K6YgABBbJ51YhRGlJU6cw3YS21FJSFl/xj7J1YqnjTVs3ob9sb
	 bFOfnsbQ9kDQCvB96zxGdK8L7wchCvFDl9mBoJDTkVEf4gFDcZUjohLC42xmQdQLYz
	 JZtLUMvvNBeIj0MqQtKs8XLS96YBWvFnxAx5WqAFF5RwWoLSS2i2RWhBKOrCE/6Q3m
	 cWg4c9NVZ6zqVBmwBWk6BMde8cecdTmq2dZ47pes81Fys3VkVY8G34U/QSV4XyoNDd
	 DMCo6Fp6JuNPa4Y2TuLKMLnGW6eVEmf5peqvr+7ewlPHLvlviRjeFdhBLSAi62WL/n
	 F9IPmjk/UciCw==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id C7157C909E
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 15:05:45 +0000 (UTC)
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
Subject: [Build #34779840] armhf build of rdma-core 67.0~202612291250+git83cfbb8e0~ubuntu18.04.1 in ubuntu bionic RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179855674578.373133.11291303710297049497.launchpad@juju-98d295-prod-launchpad-51>
Date: Tue, 29 Dec 2026 15:05:45 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: cec1f66b7883a0571fb3a603dd92327fcc8900e8


 * Source Package: rdma-core
 * Version: 67.0~202612291250+git83cfbb8e0~ubuntu18.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 10 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34779840/+files/buildlog_ubuntu-bionic-armhf.rdma-core_67.0~202=
612291250+git83cfbb8e0~ubuntu18.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-101
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612291250+git83cfbb8e0~ubuntu18.04.1 in ub=
untu bionic RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
779840

You are receiving this email because you created this version of this
package.

