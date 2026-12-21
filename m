Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865240;
	b=bPsxuw4UE/IuO3f2vxGLjqETpnWD3t//efSxHLSpM2bkGfWrSEOD1Pw78gbJS2WeFs9c
	 0HkjKzxSBFCmYbIBwnLiAXI2wgxywzYMHhoFeo2Ub2aPsWj2b7EEoRJ1BlYQ+8dGsuX+H
	 W7ucsKF+hAjj18O24NgXGe+fJAywQlcd+ZiuIkIHsfwJxwF8xljn0QPJR80CpvVLVuxTB
	 0O/7MoWGVzT3q/X38MZTCEpZzex8ZBZIXdX2JAFNy5S9+dPJfWLqi8/22Gs8LG9qrCEkE
	 xr3KGbIVRghhheyHpOCZ1MyfhNoonF+0oGhFPow1XHUHrdO3VX7fUavFcZIosIJFwlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=z4sWSX09TFoojcQo6OQJ/UkydmDFk/q7/1mFtPCowVk=;
	b=zLoiUydf0l0C0WPlf4DoGetUCEGPyK2RuhPh52pURU1lf4tT4yk48kstOgqbn4GoUfZG
	 srvpOE8ZepXSm4yh+/ik2ZOlUKc5IB5mFBTm6BLZnj+K9vPPOsu6jjzoDmpbKyOW7eLrB
	 f7wwgIsvpV3nvAlGebd5S8JHuFegxyhlW1oFu2+1oxm6IivWoi38sruzE7FADdPBuNI9A
	 0ndCf9wJKVOAsa0+Fv4ZNqz8H+MaVQkbJObB9m7Zz34lNNmmZ2FxaYsq2CHmc95ksXrCI
	 QxP3DGHRI+aRYc194mE6vjD6Ar4D0gmDn76FgTQkAoQUrinoNcESjMtc3w9pYcO2Ndg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=j0PAdklb;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE4A606A33D
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 15:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE4A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=j0PAdklb
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id 91F333F7EE
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 15:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1797865237;
	bh=z4sWSX09TFoojcQo6OQJ/UkydmDFk/q7/1mFtPCowVk=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=j0PAdklbkAuXXJreasw6TmplV3tBlMxY9HUg2PQ409TnrUxxtSvrPHA+Pe+yHeUrL
	 RuaRFVzBY/f/3oC7qc56J0HFdr+Va53u+zL1S1ceGtJ2Vx+ij+pB8koTd6MdJudMDh
	 RRUtlGy+zZWyLmzVQPshwu/HR39tNNduwR2S/EiZU9OvLkBNEP7O/9+Et4lQVR0lNo
	 iFVCnWESC4GA0jTPs3sfsHQTiiKESmWBUbMqkORZvDyMpAOTOMIAd/Hs4OdbDtkRtF
	 D9ocVX9Xvs+moNjwW+HSzELv7SlnijLBELSOqmGQl5h8Px9IZZ5QFB72WD3SYM6+2k
	 QeeJJBUpZMXaA==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 7E804BD8B1
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 15:00:37 +0000 (UTC)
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
Subject: [Build #34739987] armhf build of rdma-core 67.0~202612211252+gitf997d6490~ubuntu20.04.1 in ubuntu focal RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179786523742.1791184.1579439320376081479.launchpad@juju-98d295-prod-launchpad-51>
Date: Mon, 21 Dec 2026 15:00:37 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="50bb81c2ac9070fb86e2063f71615542d3cea0fd"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: f75111aa215ae38d6a5339f7c53ece996451476b


 * Source Package: rdma-core
 * Version: 67.0~202612211252+gitf997d6490~ubuntu20.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 8 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34739987/+files/buildlog_ubuntu-focal-armhf.rdma-core_67.0~2026=
12211252+gitf997d6490~ubuntu20.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-042
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612211252+gitf997d6490~ubuntu20.04.1 in ub=
untu focal RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
739987

You are receiving this email because you created this version of this
package.

