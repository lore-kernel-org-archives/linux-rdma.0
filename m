Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642410;
	b=gBQJeooOC8mAaHp960Q0m0SfCxvImip4SyCTdyIesk7m/N0udLHRNMa/O2/r3enW2Hri
	 LffbyF6COgD0QUvIDNJC3HqPEr9L/S4kUUYlmK3PrAleEzd1w8UbLlm4d9hmey+60ktPJ
	 M5C4HklWiy9JitTyCXMnhCeXRdWSRhX7tOI+4cf8ohJsjZC1jhAYrw2zV/iNflLV8cE3V
	 5bmx4KEWKFcY4HlzdnzHhZBB21cWrDZoLihF2BaNgg24oznV9IlYc/clmxGP/+XLA3poj
	 CtCPV2gENIkvQxNHCevkM3hcLc1P8XFC7h/O1cGnheEfyKEqztaoE13N+GwIZQXfeFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:To:From:Subject:
	 Message-Id:Date:Reply-To:Sender:Errors-To:Precedence:X-Generated-By:
	 X-Launchpad-Hash;
	bh=xD6BW9Uo/F04mxHy8mYpY6diQ4pFESboQzoF2qBWAOg=;
	b=Z0KKiVkvCm3epxanD/5kpsW/aIobfHmnfjmZYyWcUYlB1SGvekz/17La30pUYg8ASCqm
	 fHb6U9K5Jw9fGTHfOVC5RXyiDOteYSG6K1CxmUOTiU7oALYX41VcFkpPlF8RPQcElP/65
	 sdueumqS03SdmYZv0Jq0nKZEy1Ek5kMsXB80tA1c4kgv8UIxdTI23gMwJtVVAI0iCdeOr
	 T63cxAvWndnN3JazAaffF1QsMhRk/QKo6ooBtmFY2idORIW+zOmGy5SE0xXD2D/YisHwX
	 XJEOx8T9zOrt3S0H7Pn5dPi8ykAMNDPA3OiKDSThCP1g8UDMyidJdbvq+u2JRUJUbUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=CEiqEvTg;
	arc=none smtp.remote-ip=185.125.188.251
Received: from smtp-relay-services-1.canonical.com (smtp-relay-services-1.canonical.com [185.125.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D254606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 14:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D254606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=CEiqEvTg
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-1.canonical.com (Postfix) with ESMTPSA id E07D442550
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 14:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798642401;
	bh=xD6BW9Uo/F04mxHy8mYpY6diQ4pFESboQzoF2qBWAOg=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=CEiqEvTgi3gB8fHI/a6R75QZzcatox/D5SLEG3otGVbTKaFtJV6AAOmlL1PiAaEMz
	 FlbiboNLQ8Wi01J1I0jcUKEFezBmXU8X+aXdtZcSB9jIBYtl2LpYJfVldEIz9GqYQu
	 cFaVc3p6dwcZwg8TeBwo2YpLzFixZWitdXoA61Jp+tA8L6VkbR+Nsw8m6DlltWzIR8
	 1tvHMbn3jpRSxitu4uOsE4C0lqZwiXM1TQIBRoViF7Lyw56hNOcC5F9DlvjwfhwRH4
	 ssxDH+DFplz2iHVyobcsq7y+fw8eUK9rAjTzCQZLNm/AsYZePxBKnRYGjqLRDrQPrq
	 A15WMtEUAngnw==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id BA182C909E
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 14:53:21 +0000 (UTC)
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
Subject: [recipe build #4136024] of ~linux-rdma rdma-core-daily in xenial: Dependency wait
Message-Id: <179864240174.1452980.366560541063629990.launchpad@juju-98d295-prod-launchpad-51>
Date: Wed, 30 Dec 2026 14:53:21 -0000
Reply-To: noreply@launchpad.net
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: f9999712c304139b4f966e037a7ba91e47c20a5e

 * State: Dependency wait
 * Recipe: linux-rdma/rdma-core-daily
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Distroseries: xenial
 * Duration: 7 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+recipebuild/4136024/+files/buildlog.txt.gz
 * Upload Log:=20
 * Builder: https://launchpad.net/builders/lcy02-amd64-047

--=20
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+recipebu=
ild/4136024
Your team Linux RDMA is the requester of the build.

