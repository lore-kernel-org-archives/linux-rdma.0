Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796448757;
	b=sSxxun5oI44s1jgWWxnm2l5NDZBPO6xIbCEHpIl01lwLxEMm61w6IwMDQByjUkcTYeBw
	 oh9MaVem2r+y/IxVKtqx4x433CB77tAjV1hA+fuq8JKB5kY6Qt5dmrRb8RpA1o0wDyMEN
	 H7ZHaeN3kC87bE7zNg6cIeEW6ke3NeqSOlStboO8MK/1jXXGvzJQb2LuZPrGKzVCWKIiS
	 T5yQ1hC34UE7WHE4rY/qWqDwMWy6j/fmLm8SjsbACcQk0B462oy85zIHN0HMwnOf9oPzN
	 ifqiiQwro8XM6rf+ZxTRf6Cx8oGIZeCyaRfg1pWR3XDTDpkf9anl6OjAR4p2PyBuNMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796448757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=GtfSpBym1hXmKxLPumeQ8gsIYjPnY28kC/1WcY2jOA8=;
	b=sVTZiX97R6fgbkal/kxIQKHSFhNG/cRZjZIcIgkEEUspwapSUG4tv7SGUNXwIteZvJXy
	 3mgr8zCYFC1YolC9Ik8gC/DkndXRhMuKmkFjYS3fHpQ4tn+/rxUZ6R15EhHTJlCUaHTTb
	 UZ3WaN0TZnOwZSnXSR/wVowp0OSnU/Ynr80FbRlFaQAyKoulM5xZsQJCcmsS44LtdKX4C
	 mXV2gszESFhQ+x0q/WGxH9SpgMyB3uJMBGtGOZEnlvmPV0L4MgcM6XFSeUJQ0b0zjTZSm
	 nSbEczdeckn+8iUvPjhH+m0YH7DXyQLUD9oVEVoLPsP9zQ++ItMC3u5cEeoZUwJZ0Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=PHaf8+H+;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FB7606A322
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 05:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FB7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=PHaf8+H+
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id AFEAB40375
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 05:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1796448755;
	bh=GtfSpBym1hXmKxLPumeQ8gsIYjPnY28kC/1WcY2jOA8=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=PHaf8+H+ihZDkrDZbTj4l3LsuM4oZhkszMO+XXaZqLy8MzPOND0CkePfdwBAdbUnJ
	 ryfBNAy4HXd9JKtdKhhdEsQxEW6PzC1J1ObZ3wrAz6pbl5mXrJojve8kBsdElCR/EV
	 nbofhmBFNCJfI0T2wdTJhk5DKv2WySdFD1RvJO6KLh1e2j9at+G2AFX9Ot7+KqCf1Q
	 CPxhjGbZjoQr+7hT5jXH9JuV3FHe4VK2kJJILLhegIDzNqLeEXfmYJm1gqTAwjx4/6
	 oMydQLntfDvNotDSj6s9Y4Zy+WyaLP1QLq+mkbOISP93RPiVy3cOy/e6y9vAzz+eVj
	 EKky59H9dF9yg==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id A3CC1BDB33
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 05:32:35 +0000 (UTC)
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
Subject: [Build #34075755] armhf build of rdma-core 67.0~202612041858+git339d28a60~ubuntu18.04.1 in ubuntu bionic RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179644875561.849574.15314456720648216483.launchpad@juju-98d295-prod-launchpad-51>
Date: Sat, 05 Dec 2026 05:32:35 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="f0ec40ff678377d166ab3b4f3cbe1631738a6d91"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: d3fca23eb108592c72978ce35a60baa42cd3abbd


 * Source Package: rdma-core
 * Version: 67.0~202612041858+git339d28a60~ubuntu18.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 12 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34075755/+files/buildlog_ubuntu-bionic-armhf.rdma-core_67.0~202=
612041858+git339d28a60~ubuntu18.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-081
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612041858+git339d28a60~ubuntu18.04.1 in ub=
untu bionic RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
075755

You are receiving this email because you created this version of this
package.

