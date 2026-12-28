Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474468;
	b=RCfsBdMVsBLXNy3h2P4be9IpUsPDdBQb3lW0r3Ketm58VX94I82Uh/JDk6PLHU2+zkx+
	 1Vl/fdegZwh9rqpyO7bdHqfgRxoCYg+/7JJ8LkON4Z1s2mSyWI7mbCLks9nx4HE3vrEo3
	 3ttAhrsUSLQAEOubBnToQa0Hmasb4q0kX0knnPCZk6GvE9qrtj2SkEFpvszTu1htAOjQf
	 nwil0hiarMONfjAoGtrNbzLAJaodw+DhCfSE2enlTJ5daa76ly/WJg5Uvh6hPbqms6ZB/
	 LGaBavMpgv67DGC6Z8TuhwUqW5KjGxn2+WDSekFSw/4qNyo29adf80E/w180HE+jOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=KXs9rRT8SaVRlpviJtWVPoyWNw8HejHRNZ45EE12DWE=;
	b=CdDv/0ZHsrhXjx6Skf3CVbSOd6rajYFvTC3zgpZdtUzO+aWqwlJeYYmRB2NNhwTOqmeO
	 9FTlw7eHmOzObwNsdPMYX8b+zKvpBoo5rIr1RQalt8qdtddVRoxCoKQ4113MRK8kpLWgn
	 IAo7rp1Op7Nl563QdnW2SLS9YNfJLjvKl53WcVV/wg2nYqUfFxqMeCinOAPv/FAw1PhrN
	 49bXI0aQba9IntKQd+B+EW0Z/k9PM7iyQ5xPTs8suTWDT/0oIUWXsxEBwgwYRx8UDokas
	 BIFdB16RDUbpGcbtWqN76GggiIHBjpVdG+8C6Ie9Lsfp+1qezBdKdwv73Nlz38meG4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b="XuK/uBhk";
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23D0606A335
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 16:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23D0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=XuK/uBhk
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id CBB644268A
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 16:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798474465;
	bh=KXs9rRT8SaVRlpviJtWVPoyWNw8HejHRNZ45EE12DWE=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=XuK/uBhkccWyHTUQAECTqnZGdwJsLlIVS7Dho4GhVqWcBX5SSlezvc5sQ16+G8oPw
	 3l9uJTV1e/3EwxkFeBeBxp4k5UH8bObVod3gBz3DNtIBra0YLZcqnKaCBIp2t814cV
	 f/yFgv+CP+2xoY4UAnXfh1/Chlhph0jfQdZDjiTX+VQxRvR56vE8nYW0bqUiNgIC/5
	 21DoSJMX0BuUkealbBYyXZpuMhvuqVtQnuH1isGhsjpctHAKlol++AvOaVnzmfnxHd
	 r346IaDS+rsQCH1Qh8QnITXLAPTcRuraGfUpNEOzSkx+tmbj2SXqUtivz/umMhcoNn
	 392C+8AeEytHw==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id BBF79C909E
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 16:14:25 +0000 (UTC)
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
Subject: [Build #34775501] armhf build of rdma-core 67.0~202612281257+git2dd43d679~ubuntu18.04.1 in ubuntu bionic RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179847446574.1866717.31519549247357531.launchpad@juju-98d295-prod-launchpad-51>
Date: Mon, 28 Dec 2026 16:14:25 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: bf08f7e45611560d47917830fca5249da6e02bb0


 * Source Package: rdma-core
 * Version: 67.0~202612281257+git2dd43d679~ubuntu18.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 10 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34775501/+files/buildlog_ubuntu-bionic-armhf.rdma-core_67.0~202=
612281257+git2dd43d679~ubuntu18.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-021
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612281257+git2dd43d679~ubuntu18.04.1 in ub=
untu bionic RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
775501

You are receiving this email because you created this version of this
package.

