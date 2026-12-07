Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627580;
	b=NsfdP/9ICo4AKYBTX1HijGGD5Brrnbvy83KerpPEUWOb5YnLCa/lDZacZQWHYuw+OXzA
	 s+ui5cVv33H+Hg4uHCCnJFIYmvLphcL7GEEE5OKA03pQdqn6ZqS23R0twuEYF6F9S5HqK
	 QCF+7PtwGX8R/1KAsIwIUdrZ+f52BUGhBOE0B0Ll3ormg1FkyuC6DlwdgoD5CZCnAxiCc
	 O7MqvFmrkEsTNx887bgN5/ikYYksRrS3mvLbb9OGG5N1k2n7neFbqVpol/OcW5JvYnGCK
	 0lEM+HpWsI903JRyUMAJR2rfLuRLsGBpiQeXs/6+nuQpgdLv8D+AplB6hTMNsgl5QWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=WhIFq+yPz+zCQNti6O0Y/jEphuz9+w7rm2x5QHhvNcs=;
	b=D+KPrcLpFiwg9j4EnJGNfayV3puyu8ByX7ofmM/GyfuawBODeYitnYCU7oL3HjCqoJIk
	 A+1n/vUFf+bF5mcWHVQfin6QczWLUB82nKKpvJwleL+tmCczJwYVKugWoQdJq9Ds+9U1Z
	 eYNzCmx0p+r7bQ8WzNuOi3o3t5aSF7szdIZU4fyk5eBNf/S3Lv2+cIJ9gs6a7r2HvJ4Ov
	 gja4vW9knd9islv4A+fTHk0bURJN0Nxl/Loe83xJ6y+wrzNb6ZL1jsY/Qd3vShz2Ci2bW
	 mYI4373jbmI4P/BuMTaKhmtve8XJda9gkxRuTtuxac0/qhGzR1X2rUusH7RmOmbG41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=An883q9V;
	arc=none smtp.remote-ip=185.125.188.251
Received: from smtp-relay-services-1.canonical.com (smtp-relay-services-1.canonical.com [185.125.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4486F606A31D
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 07:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4486F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=An883q9V
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-1.canonical.com (Postfix) with ESMTPSA id D1D1D4004E
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 07:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1796627578;
	bh=WhIFq+yPz+zCQNti6O0Y/jEphuz9+w7rm2x5QHhvNcs=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=An883q9V28x5ukX0yFzBtX7hh36ugl0fTYIZrzagVnoyZGsYUtgs+rt1xkVmocvrU
	 EuUYimBQcg1RMCxUkCJleiyPaunDs9j4hqorg+GALyPjTQYdPHbl4OHv1NNVRj8L9M
	 5L62eAv0C16gJHO7I3ijzxk6mSvWyo/JDyGn56yRAHahEF6Uxqp4ixoD29IRcoezpG
	 HJLTea0hB29XQBkII+CctQXrpnO1H/uY44VF41uE9bnOJAkDwI+N7+cwRfUGb7LdgC
	 61UoFnDiPhm9TbTECT7Xlpv5RlAgAVzOPLcA61JWzAF874IG5tLBoD9h/LQ0FMpKMx
	 zTOzwItIR33fQ==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id BEE74BDB33
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 07:12:58 +0000 (UTC)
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
Subject: [Build #34082924] armhf build of rdma-core 67.0~202612060918+git035047aa5~ubuntu18.04.1 in ubuntu bionic RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179662757875.3311606.11671569650323026117.launchpad@juju-98d295-prod-launchpad-51>
Date: Mon, 07 Dec 2026 07:12:58 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="f0ec40ff678377d166ab3b4f3cbe1631738a6d91"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: b33e74de031cac885bfa8145dc85c172f3a77eb1


 * Source Package: rdma-core
 * Version: 67.0~202612060918+git035047aa5~ubuntu18.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 8 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34082924/+files/buildlog_ubuntu-bionic-armhf.rdma-core_67.0~202=
612060918+git035047aa5~ubuntu18.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-107
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612060918+git035047aa5~ubuntu18.04.1 in ub=
untu bionic RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
082924

You are receiving this email because you created this version of this
package.

