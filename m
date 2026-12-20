Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777530;
	b=P9kxCwoSTpxcdUyOq1vlcj71BBg3lqZmx2op3acVRief/NbAKYIpspBXMEPnPpqsMlpL
	 AGGY9P4snryhY9vAR58T965KDbL+Zi7HYhqTNB6MZON9r3od7r/W75Aeu9qUMjGrNmPc4
	 mRxHocqEVCepqW1e4uOcfjtp9W39upVISL13SIQLY0L1gdPHfN3jbAjI2yFMwxj82LYyD
	 /IMgiJL7kWayLwQyXUR+sUaIoZeX2cdRxqE6DflZMzcyY6rIvLiVwvVj1xFAsPZgLkF+x
	 VNf8uNToZr8vvaxK8bnS3uvN1z4n62gElQgT+xHj9LAjT5/8iWqegLDjP46yDyQypGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=h+S8JKYjEOHr4fy5TDIA82oNs30WRgrlz+LXujTG3+Q=;
	b=bNsK0y+KHrbtqyKjLwU08ew/NqoJYA+nUj3yz6YRVHCgJaR4ncZJnf4A/UZqn5NcpU5t
	 1nnmBs/EuY2vs32XdP8tSoO/EgPcJD5JgppHe9fLWhf92pCDVzzFpZ46AL+pe6ZMJlxNS
	 8V90He8NiICubv0AEWka4LTCJrvhW5/CoIJKyPn6hjMLtvAulJEn7/NIOuTH88zW96PVC
	 7EnudQlT9ZGDl3bphdac5nv8i55E38V+Y0TmUTezSt8uWjt9AcaSiWTw7ZDx7saeR8Ke/
	 /tboQn97yIb3URsT2MM6mLueozz3Yj9AB4arkCEc3yXcO6hWx7IMBIrnisNbVb5+LBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=mt7t8ZNR;
	arc=none smtp.remote-ip=185.125.188.251
Received: from smtp-relay-services-1.canonical.com (smtp-relay-services-1.canonical.com [185.125.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C946606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C946606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=mt7t8ZNR
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-1.canonical.com (Postfix) with ESMTPSA id 627B13F4D1
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1797777528;
	bh=h+S8JKYjEOHr4fy5TDIA82oNs30WRgrlz+LXujTG3+Q=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=mt7t8ZNRZizMYWaqQyP3aeWsXQrnfsQRCUFwMM7UXmQw+wLDc903WTuY5gq0QMOZw
	 KM94OmmfBiVYAGgp1jM0hyHqiej4jVKdhkkAWoK39E9fKsPvciOA8ddg16gL91q3nz
	 N+POatVM3i1umgxeGK6xCdRx2ouNa1LBtaigXcCeFEwFi2EKpr1PXF6nPb64EX2NWl
	 QzlmmqZ/0SGi54zNBEy2wW3uDUQmVS0PIE1qVW3PNxlh8l60fK4n9+qwoUP1tAb+sb
	 ympWB8mHSNaP5aZiKn9V2+VsFkdp0XHdixvoV+5H/mxtPbfcCMRNHyZPJXXeE1rFko
	 pTtQVvfNszJqg==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 4D6BDBD894
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:38:48 +0000 (UTC)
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
Subject: [Build #34736383] armhf build of rdma-core 67.0~202612201316+git8d7d5aab1~ubuntu18.04.1 in ubuntu bionic RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179777752828.345879.15870218953435642161.launchpad@juju-98d295-prod-launchpad-51>
Date: Sun, 20 Dec 2026 14:38:48 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="44e4c115ebd285b1a699609fb573427d64593d81"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: df63b36fb24ef92d724a545295961444cdda60f3


 * Source Package: rdma-core
 * Version: 67.0~202612201316+git8d7d5aab1~ubuntu18.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 5 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34736383/+files/buildlog_ubuntu-bionic-armhf.rdma-core_67.0~202=
612201316+git8d7d5aab1~ubuntu18.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-106
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612201316+git8d7d5aab1~ubuntu18.04.1 in ub=
untu bionic RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
736383

You are receiving this email because you created this version of this
package.

