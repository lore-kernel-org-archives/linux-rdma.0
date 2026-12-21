Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865317;
	b=dxkLLx5KXL1/paa8Ra6FS/CtSqe07eEui8rfpm009MC7gC9fHMnEGsD/ti1OHsj+Aujs
	 4GS/QE+pynNChAlFamt55lJtidAY4ja5Y0c/ABgBRUQrPUp7fod2u1FNm4gfWKqg9Xscs
	 itRrI43T+m+2kNV++spVZA1fZw8a/eoVGzDLOhVYHsVraBxD7ZMkmY6BDt8sGx5je4dJD
	 pxALngq6qGlIAS+44uMaKZLy5q5G+pl4VG7Karx3E/BF2lCQQXxlgMYurRssEjc2EEFB6
	 dy6QvDa0brbGLmPGp+f3rIuYJOfeads+OYon8cCFp447Su9NdaTc6IV7X7SqHcCHM5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=D/iAAD6K8WwZXG5GIduhNmD3ovxFMGa8AH4B3zGIlxs=;
	b=YVpPlMvHxAzF0HYYqsyygaR1S/s/DpPSxb+lltKRHnfYYEe34uf4bhehA5pQ/NvEVSyX
	 XhsRva5jJ05egsxN227JhXb86xaGWON8fx5Cj0zzcWUJglVKplGSEQuq3133Rx2sXcol2
	 S0Civ1IlwDJetIZT4UuwMGgsKkSD+gK4HRZ9+ryJWX/xQky4MA9bhJ96rlwOWVzK2jNEv
	 1a21WqkN7JW6bGlp103wZP/SWq79uZbUQ0BqCaZKtsxsVYK+VPTIm03POE0wqPaOGtyxN
	 9+MwADCMAXJ0SkFH5zMbF3dRLORKv3BYjkwFFA+IsDp7snDTsPqxbDisa6CFcBh1XSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=iUrNRfyz;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BE8606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 15:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=iUrNRfyz
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id 105F73F7EE
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 15:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1797865316;
	bh=D/iAAD6K8WwZXG5GIduhNmD3ovxFMGa8AH4B3zGIlxs=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=iUrNRfyzD6qsShgmsblnQE1olbtwfMQ8JQptHn+hxzNGLmQ/jxP07kpl7Odrd3GPa
	 HbTKVn3KHGp67Fn/Nx36/FWPyMH7n6pqtqv8BsQ0XFwuk0/LtD9j5ZxZdK/wm+GZbJ
	 u6VaZ23qArBpqouMXq2fqJT8ufGAKQZuJC7/STIsGLpmpGHfMeg7wiys8t93AkrscH
	 +SILjifBFIHmQn6ZUCfvON0jNSvDAwSfYErBPVe9T2cgx3saW43YCF8I+nSKtsep1k
	 YQeZN8kDRHgYbMhjuUWWLrUZAaaL1h5So96A8LogWU7d/RBX8tzB3KrYLcxM1a9bzn
	 akuFGQwRNs/kA==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id DB856BD8B1
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 15:01:55 +0000 (UTC)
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
Subject: [Build #34739993] armhf build of rdma-core 67.0~202612211252+gitf997d6490~ubuntu18.04.1 in ubuntu bionic RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179786531586.1791184.4326641054234531307.launchpad@juju-98d295-prod-launchpad-51>
Date: Mon, 21 Dec 2026 15:01:55 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="50bb81c2ac9070fb86e2063f71615542d3cea0fd"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: 23b71c28863fa2fea550af8cc72f25be02c61e1e


 * Source Package: rdma-core
 * Version: 67.0~202612211252+gitf997d6490~ubuntu18.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 9 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34739993/+files/buildlog_ubuntu-bionic-armhf.rdma-core_67.0~202=
612211252+gitf997d6490~ubuntu18.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-113
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612211252+gitf997d6490~ubuntu18.04.1 in ub=
untu bionic RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
739993

You are receiving this email because you created this version of this
package.

