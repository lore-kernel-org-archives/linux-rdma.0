Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627527;
	b=DMiYLVnzusuotYozkSXidMo0GJ9m8PTLnN2a/ffLQAeRtVbURxjZ544SNVtVjo7WViWE
	 ljd0YPJB1uRSnqfON11vXTVIIC6pXIl2x6H18XBPQq21tQXis3qePa3vgYHIWqsCsKwht
	 GVUEMBNv4xEIR/1ZuNhUtkQWJIFW23IHdI3/gJmGJvWSYiRRbhToF0dLw/ULIoyxDFXXK
	 zH8rIVnSzXNg3Vqwc+cM47gNkX9aKQgivI5YtU3NIB9qYztdk/QulEph1qA/Z6YRtOSIO
	 Ir6JmJjyxzTZBNkL8DhN68QcAofb9rTGz6gDmjrZE2AXHzPUn+r8Tf+zE86q8iwlAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=db7k+mhXCBQCUj3OiWRpzD+SZ2bA4Nwbh2HEJ3v5pJU=;
	b=cItn3gO/2O4O0VKHnnJGAUB7Ulq+U4LHkDibUoSF1cBrqoSTSA11RMmBVHwsZ1tsYa8a
	 y4lwnEKqJhAWWhDrfpJwvrZoYSncVsGrA1LSqqC24OI7jAKrDnOs3QGZK9lgcchtWSuC7
	 RuBoFIoI6mbTWz72bsCUV23XIGJM3TUL2BNvoEPAxVlSVRv1+kJWoWLrLumMX6f0/hPOy
	 /ESTTa58lcLwE5hvxppaP8KURofydPLx2iIDn11nSYTyrYWzhQtNsoisIJfAPLXo24pCW
	 FGuwAhkt+Xq2KkBRChyDfSgYPyj8Goi3W4210zOakRTEOKncEEk4+13jYLUyTzDfnuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b="AG/EtnsV";
	arc=none smtp.remote-ip=185.125.188.251
Received: from smtp-relay-services-1.canonical.com (smtp-relay-services-1.canonical.com [185.125.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8F8606A31D
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 07:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=AG/EtnsV
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-1.canonical.com (Postfix) with ESMTPSA id 2E29D40DA3
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 07:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1796627519;
	bh=db7k+mhXCBQCUj3OiWRpzD+SZ2bA4Nwbh2HEJ3v5pJU=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=AG/EtnsVOz6ypVUg27YJxDCQ2KfQX41QCnFxFqa6KI7qwgmagxRSHVUbGsjkw09it
	 3codYxK3elHg79T4vvnS/Va+E/X+g1Z/azEo70hOjpB2hzXOAinl/2NHJs+LyPXyS+
	 v3njSNiI+4Gj5ztE1dTdx6l/HGKEanaELXCLWFMRyt2oJ9+wk+Hw8evgUxcFle2P3R
	 YrapuzMZeoqcC/httbEr2zQ76HqgRxn/TZKJaYZY0Iif2yQLX2rr60p45zPjRHPbJq
	 qHJBMDAHXndvORzzYE89JTg0YutBGTBy00//ACRiWOPBdQ0hMr/qlJlx/3f61qtUQz
	 +1RioxquKDEmA==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 07DA2BDB33
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 07:11:59 +0000 (UTC)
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
Subject: [Build #34082918] armhf build of rdma-core 67.0~202612060918+git035047aa5~ubuntu20.04.1 in ubuntu focal RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179662751896.3311606.14745366515515131871.launchpad@juju-98d295-prod-launchpad-51>
Date: Mon, 07 Dec 2026 07:11:58 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="f0ec40ff678377d166ab3b4f3cbe1631738a6d91"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: 01a3a7326e97b210cd061788767230364096c6b4


 * Source Package: rdma-core
 * Version: 67.0~202612060918+git035047aa5~ubuntu20.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 7 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34082918/+files/buildlog_ubuntu-focal-armhf.rdma-core_67.0~2026=
12060918+git035047aa5~ubuntu20.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-046
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612060918+git035047aa5~ubuntu20.04.1 in ub=
untu focal RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
082918

You are receiving this email because you created this version of this
package.

