Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443640;
	b=khcU+BPRr9XFova0Y+EuEtUL6UG/lpJfOIuoB+GaIuqzDeXP1h0EOE1Si4BmQzyEzAqw
	 24V9PbUPqIhFDTxSA+Df3A7abYOesTP/mOHiK5SVljsbxwc2pvLfNyi9mOR3Zz7omXP3R
	 lbBjp7cLVBJqIsPjdAHtbjo6JNdZt1e8rpOEkLUGq3OXf8N7eF47CE2Ei17p8bPz5/gO9
	 zOLuWmbKo2TcE2hb9U3Nf+gLu2hyo10GZ/vMZL3tMzyWW0/ngz4NKYGufnZTHK3hqBeJq
	 rWDF4ftVChAqKb4giSJfhYbO4PbK8LVed50YuTxpYhk7aWpTnaWMlIuhQ+s21ax6ykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:To:From:Subject:
	 Message-Id:Date:Reply-To:Sender:Errors-To:Precedence:X-Generated-By:
	 X-Launchpad-Hash;
	bh=37LzCxnAB7idJWRplGNG162e1izVPvZFkQQrWi83PXg=;
	b=VLNiG26nAb6KeLe3Mb9tuq2sdFkOjSpvnbDUWTmxNLlKgJdognllljP6vob0oeNJWJe3
	 eB4eCRux8Aa0CzeUSEWZrl1YvBSGRgPlcB5QG9itBz5y6qbelBHywPWs94iFapbLUcHg4
	 pfmuVZMsb2L7MW0cza3xkHrBn3gOMIfy76wyW1SfNWp3UXOVZYc/lTsXiTm8wCAuEdRch
	 tOWzZm2w32w/Uw66GZ75KzE8yqSNqyBM/ACbNXykX8Ra1w1rZ37350EU6YGpbQvjbigGG
	 Mez1KmmdegoRorcguH6H2Meqoo2LCLKWmckBhDGisllkeLhElyalod5DmuMysjeReyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=HVDYNRC1;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E28606A68B
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 04:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E28606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=HVDYNRC1
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id D98103FAE0
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 04:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1796443631;
	bh=37LzCxnAB7idJWRplGNG162e1izVPvZFkQQrWi83PXg=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=HVDYNRC17XO33sXzLRX4wauEATO4/fyd1XhmmL2mnuXHUxLlBskQnZkwW7qT0au+8
	 rrTWKqQt4TQHqIEF7ZcJG5ZRw+iD088FlHD+WAt+NovUBHRWs1ufchS9GtTtLHjnl9
	 4XmFnY2lxmNXX5tzQvZPKJrnpgJ1uO8cmDHDTHAjsA6SpnkaqvZE8r9bq4VnVvNwu+
	 6eA659vW4rKihF68jHxdITPfwKh3ASyohKqMOnVJWhxgS7kVhRvqtm5IaP8Rj6Mj/G
	 kOA9A1A5M/N5URkH8HOT3mjScSylaWorestQRpQ4QPch6vS2/Vx+fIe9KtYSA6nftx
	 RN7Wr22ayYKzw==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id B0C42BDB33
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 04:07:11 +0000 (UTC)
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
X-Launchpad-Message-Rationale: Requester @linux-rdma
X-Launchpad-Message-For: linux-rdma
X-Launchpad-Notification-Type: recipe-build-status
X-Launchpad-Archive: ~linux-rdma/ubuntu/rdma-core-daily
X-Launchpad-Build-State: MANUALDEPWAIT
To: Linux RDMA <linux-rdma@vger.kernel.org>
From: noreply@launchpad.net
Subject: [recipe build #4123985] of ~linux-rdma rdma-core-daily in xenial: Dependency wait
Message-Id: <179644363163.849574.15365773127197738822.launchpad@juju-98d295-prod-launchpad-51>
Date: Sat, 05 Dec 2026 04:07:11 -0000
Reply-To: noreply@launchpad.net
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="f0ec40ff678377d166ab3b4f3cbe1631738a6d91"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: de6dd83c2c0b2f0325fa9208776a1213e692eabd

 * State: Dependency wait
 * Recipe: linux-rdma/rdma-core-daily
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Distroseries: xenial
 * Duration: 4 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+recipebuild/4123985/+files/buildlog.txt.gz
 * Upload Log:=20
 * Builder: https://launchpad.net/builders/lcy02-amd64-085

--=20
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+recipebu=
ild/4123985
Your team Linux RDMA is the requester of the build.

