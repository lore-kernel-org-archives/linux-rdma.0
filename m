Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556050;
	b=mPWiBwkem8sywsuFJJrmR5dUTZtWsffd+kFTM+8hephEO1Fp9UUl/2MHtK1zg77sqd24
	 27NZFOp6Tp5oAfyJxvjSBzEKz+1NuXIlKBR91Q169anivIEhFKLxKoG0LIb4qlQfnirIQ
	 D0Wxs7s2FRoQ7EWJcCptouMIwlyScGjh5Fjp9LGdm7kAtKpHgwMPgGS9bZYiXJkWO8UE1
	 zT2Z+Ve6abND94flDChJx4y+zWG3uGldAshRoE+hNKNd7v16bLioWYbuefkMKhKQnmRp1
	 Efdt+IbnB2r3fKBjjaeKLJAB2P/ufUaYw/8cb27uwvVtEGn/VO+lvg1wBXB5ie4kKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:To:From:Subject:
	 Message-Id:Date:Reply-To:Sender:Errors-To:Precedence:X-Generated-By:
	 X-Launchpad-Hash;
	bh=safyObX/3x17Sxfm3/vjjrqINLwo4lgYnNbjOlbv+Ts=;
	b=zyhRW9FkBbO5aXnoFI7n/wQrTwkaJwQjgEe3Qfbm064P1vPnuATmCt4pLdjIFCSX5G+l
	 lcc+031H8tKGjO88Exb0PMxuF+XgMP3njWAtEAYduQBk1BraF81cein/WvClDEU2ZGFm8
	 hStmc/YRw4XWYIWhbX/HqoawLJvOCK0p3At5Jev00AHQXQSMap+97Fc5FeiN5Ajtp/T3K
	 PBd49WntE9vPxEXRgisZD43DMcvbEqvtFgTPCWtecd72P3rOPfFrPno4vxJgTN9KkmcCG
	 ROl8DQa7XSusyPIZ4nalF08NC2a+qyHdAJACsJoSTblvyIl9EQUcGchgJtnZQA6sLjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=JQzQSlGt;
	arc=none smtp.remote-ip=185.125.188.251
Received: from smtp-relay-services-1.canonical.com (smtp-relay-services-1.canonical.com [185.125.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B859606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 14:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B859606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=JQzQSlGt
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-1.canonical.com (Postfix) with ESMTPSA id 49E5C41678
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 14:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798556047;
	bh=safyObX/3x17Sxfm3/vjjrqINLwo4lgYnNbjOlbv+Ts=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=JQzQSlGtgY7FEjRo9T5Ds35yvjmuWwH06QsroNGy839bgw9JNVZciGdg1ElxoT3og
	 iBUCUF6LRzOHu1mhrtpbm2WsdAAkLoIiCU6p829fDan8tgHn4dgsncr3sXlBrs2IIl
	 u9vl8HBIs6poq/c4x2ezlnGfUeqAnev6O1W5aEXqFd5vTmFisuF6MnfQ2fJhI02wpw
	 qCbGyBb5pAN1KOeGlKSwxGwSorEBmzRIM0zm8pCzM/Xb2a8JsyL+K3SVCnpkCrolco
	 rstLC4l84MmukxVTBJQ32O08oAY01p+1x3maZWSg5t07lelCbbao2vuu6sPzC+fs4M
	 wD0Hte5XBRj6Q==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 2751EC909E
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 14:54:07 +0000 (UTC)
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
Subject: [recipe build #4135604] of ~linux-rdma rdma-core-daily in xenial: Dependency wait
Message-Id: <179855604712.373133.6560676167647531627.launchpad@juju-98d295-prod-launchpad-51>
Date: Tue, 29 Dec 2026 14:54:07 -0000
Reply-To: noreply@launchpad.net
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: a33cc65def4164578e6f468d08e891e0c0025420

 * State: Dependency wait
 * Recipe: linux-rdma/rdma-core-daily
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Distroseries: xenial
 * Duration: 6 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+recipebuild/4135604/+files/buildlog.txt.gz
 * Upload Log:=20
 * Builder: https://launchpad.net/builders/lcy02-amd64-038

--=20
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+recipebu=
ild/4135604
Your team Linux RDMA is the requester of the build.

