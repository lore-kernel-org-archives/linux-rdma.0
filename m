Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728720;
	b=ze39c1GT96Rryrp6FEyZLakERobIbJ24Df03q3Hdv13bWuodbzjQlMcmPqBGw7IHLawQ
	 WyH3STAAuqHWPemFoypkMZpWA7aQJSRpQwFBICBrRUTL1tMD0bDviwVKNPuk9LRc7SHF+
	 e014MZMpl7YVwhiDJMVEQGnQ49C59VIvLQtaAoTpcuVMCXFGO4B/vd9uPtgTce2Ej5Nyr
	 5l54kNqod3DQr54qzf3ZXhRtULyNfWzcGESW5Lwyp031zfJej0wcHBFInA6CG42ZA9MWL
	 DtmYhLW4yYoNICOx/qlv+XId9NLvnElnTqHPuWDSrZg4U7LyWiXttSNloKEIBtoYAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:To:From:Subject:
	 Message-Id:Date:Reply-To:Sender:Errors-To:Precedence:X-Generated-By:
	 X-Launchpad-Hash;
	bh=1T5Vcyoj6Oj1E4Cmi7/PCzpJdEGjlMkUbcr1IPKJDo8=;
	b=fOdvBIx2TnKC4IvBTjBA+KPoec0ZXb8+vIM6Ok71mpsXoDwICjqLhkpynux+LE+qt3zE
	 fvdj4pW89tJAiYJaf+pTz1V+4SJ1XDZK7XHhqvSirxxd4/wLRq7OcJwZqYECQIrgbs8tJ
	 OEuRpGjh+0HXMGq91DjzPoZ1YB8zDlWSPAZtCfJaNmfe/zNgMjXYrqs7CkPMPOwdKurmJ
	 VPb7TedPbvB3n/XnjmpDkcDjAaulDmxFRrQgILR6iAfO9uCGtQCd1t2+EY5GxvyoPUP+6
	 +wjSswOrYFcIPl7WvIQiN1WUYnbPb4cX2wPPGoXi5GAlB65iZwLdwQCMcsSRHa/OdoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=d5Q1Uv8n;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C466606A683
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 14:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C466606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=d5Q1Uv8n
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id 989DE41809
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 14:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798728717;
	bh=1T5Vcyoj6Oj1E4Cmi7/PCzpJdEGjlMkUbcr1IPKJDo8=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=d5Q1Uv8n0H+BV3HQOOVaFpe7JycPv1uYP+oPWBQ0SWWqe9CDLOX/3+XQY7F0e+jvr
	 bh0jweV6KIw0wq5SPe3f+a2UDbhvyLyhBE/DmUiHib/JES1KHFjb/UBledsUvlYXll
	 Ke6aZ6opk3D35zvXI1DKRZ9FdOpFd/mCz/sjbhuzy6YyJ5UW6XmnE3j/aF+rEU3E0Y
	 KMSxCQjvOXG5x4XpV5aolGnhgSfED9+qot3Fc8PDtivKIHiHpb/WdvP8llZeWJEq8H
	 wx29veRuzcPFDTJyWtcafnVeZXJ5xYGt6Hq1eg72lMVcfk/7qCqeEkSUcPAHrjxSCR
	 BqwKhsLcR2WmQ==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 78C32C909E
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 14:51:57 +0000 (UTC)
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
Subject: [recipe build #4136533] of ~linux-rdma rdma-core-daily in xenial: Dependency wait
Message-Id: <179872871746.2326438.7859294124214491354.launchpad@juju-98d295-prod-launchpad-51>
Date: Thu, 31 Dec 2026 14:51:57 -0000
Reply-To: noreply@launchpad.net
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: 119f023b3fc04f51dce1d670fc38d8ceca361b27

 * State: Dependency wait
 * Recipe: linux-rdma/rdma-core-daily
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Distroseries: xenial
 * Duration: 6 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+recipebuild/4136533/+files/buildlog.txt.gz
 * Upload Log:=20
 * Builder: https://launchpad.net/builders/lcy02-amd64-017

--=20
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+recipebu=
ild/4136533
Your team Linux RDMA is the requester of the build.

