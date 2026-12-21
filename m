Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864615;
	b=BcoaaSVyQhQhX3QgaRSbpgHYSj95kdULnnreqexJCv+hnq8n0Hh+oNGMtDxSLNQdWkeD
	 Vu/GfWnD6sebYhBvCQ0UiVM2UwnxPVQDmjdEvbBQp8LigQDvJXhlN2Q1/oC7UdHxZGwPY
	 pXNi1bb/zGt8YcLOUALW/nIM3Vj7QgPHvthpgLCi1HDqjJk6ouGfoBhlU54VPAQXrcSlr
	 u7KfJGZxLdkXP4jNS/IzqJsTu14SyN+nbROyzLQ6VaWkky1Wgis0idz6qoDjTbylHY5sL
	 RAnW+jn+UwIo93/hrsyngwI3DasHE4m8xiU+8XiUZ4EaVupU6U388UZpE560e0eSuvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:To:From:Subject:
	 Message-Id:Date:Reply-To:Sender:Errors-To:Precedence:X-Generated-By:
	 X-Launchpad-Hash;
	bh=ofUmi6losL+yX/C2M0UBcgr+sbWLROVVo4+pSKI88cA=;
	b=loWhRnxBu5DFIyc1cFLoeSGE5xIddI17E7sXvQ7Kg+2b3exaKokPBljAH5SZSFZp+2zt
	 y5UYd3U3RzIP3wRPG8jlPTELLkeQ42j77O68RaAqlaZy/imUYvgdvSHoGtzPJlUrk9BoH
	 SRDX12A0vcGTqy9x9cCXjEVzIxhHL4HWIQ0LiwnwhP0ydDt94aILHdrTkM0s3MzYg1WqH
	 QLTwhIehK3LkxkpriT7HMOlAb90aRKwqHY3NQOTCOgsa55flj9lqQ22k916P/2OcTwAav
	 Mf+6/THsIgDxxIDGg2QuqQvB5POjCoyisVzFr9YZnzHJH4krFM3+ffJJpZNHDOVgfuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=nfmSJ79F;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859DD606A336
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 14:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859DD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=nfmSJ79F
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id 646AF3F066
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 14:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1797864607;
	bh=ofUmi6losL+yX/C2M0UBcgr+sbWLROVVo4+pSKI88cA=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=nfmSJ79F41lvOvOOv/tDrYXJz0n6HUifilTt9K+xenUj/dW9LcERXLqEvTrvXGgj6
	 U+NLnzmRHuKA7YaKBNRwTKaeeB8WYWfYuTemMA1pB4aGfQMzqpnf8AAqpgwa8abJEC
	 I9BL+VBsG0quiYJhRRF6JTfxgb556HW5dn/eYPNiqo9sUWuDwZCl0EfKdmQPOQ2MvM
	 PjK7JqCkJqoJNfVV9yQyq6r90S9DC2503Otds/bSBCyO4FZk9YMoUCiY6Pq4wRIFDe
	 G3BgbfhPcrkHYXKihTX9IzV/Rk1mB9TMmQqwM/KC3t/XX+N+7YC6yD/OkK4IxUnabe
	 +yiyMNDJ6J58Q==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 491E6BD8B1
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 14:50:07 +0000 (UTC)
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
Subject: [recipe build #4132068] of ~linux-rdma rdma-core-daily in xenial: Dependency wait
Message-Id: <179786460721.1791184.10436254129016657114.launchpad@juju-98d295-prod-launchpad-51>
Date: Mon, 21 Dec 2026 14:50:07 -0000
Reply-To: noreply@launchpad.net
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="50bb81c2ac9070fb86e2063f71615542d3cea0fd"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: 13c3cf90e2056b094c709b5fbe68a7e41a3f6bf6

 * State: Dependency wait
 * Recipe: linux-rdma/rdma-core-daily
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Distroseries: xenial
 * Duration: 5 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+recipebuild/4132068/+files/buildlog.txt.gz
 * Upload Log:=20
 * Builder: https://launchpad.net/builders/lcy02-amd64-092

--=20
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+recipebu=
ild/4132068
Your team Linux RDMA is the requester of the build.

