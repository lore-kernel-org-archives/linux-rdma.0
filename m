Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556748;
	b=LPj/PpmDlWR/HldVdSyIjxwp94I26Z66Q2pEt7jHj0W8B8+0du9jtyJi9N6DYNp7eKgs
	 RHHYXuhi4Dof68H24tO5hM0N/KdA7XYnXgFZZmmjg45OIj0VimTC06hh3r/hRQ/I0l5dY
	 lV/MJ9W3mJ4WHUS8K54TMGk/qzidOghOyDmpexarwlqJsbHXswYdzCtYpgpl4B8X01ErB
	 nxOhHyIIXpWUg+eTJSBbeBeFLn8q3Ya/qlGTfvFTyr2tzXlGbG75Gx9ItWZG193hjpahs
	 32nL+V4Dhc8SFMSZM1eF6xz758eO77snfaZF9LkNB/5ksAulP2+4B6HXn6By8VnvIzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:
	 X-Launchpad-Build-Component:X-Launchpad-Build-Arch:
	 X-Creator-Recipient:X-Launchpad-PPA:To:From:Subject:Message-Id:Date:
	 Reply-To:Sender:Errors-To:Precedence:X-Generated-By:X-Launchpad-Hash;
	bh=LKLFykBSEmzew9PDsV0bsVvcjCOEKK3d56YVpm3VWsg=;
	b=WTUR6Sb9ezcYjMR8YbwKVBRWwkDSSbUtlCUj41hrcasAxopuLQkbO65qN47lmGXBuvXH
	 25U+XDO11AtBvNKpX+4j97oEp8/LdyvmCtxogo70laMd1Y1nDT5XrSqKSszfwiiXPRV0Y
	 sMnV6T9KYdyIHISPHh5mqgDWuwVwURNfGI5cqeczRbUr4h+ZZU2YeUPml2AKuC1BYEP7U
	 GpXqb4WvL4oxv1dRvyUtNniUd4Xolihm/aRUpY1BXGul+abCkMdVXbE4/PYgWwVf0TyGj
	 rwBisveTDPUOKg2Pv3rbPMMdow+2qZqrrvUDoJyvhuk+H5w8Ra0oAjiQx10zUWhqNIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=f2jBH9i9;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F43606A685
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 15:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F43606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=f2jBH9i9
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id 94AE5411E6
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 15:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798556744;
	bh=LKLFykBSEmzew9PDsV0bsVvcjCOEKK3d56YVpm3VWsg=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=f2jBH9i9TB7bTdqnptEJP245n0A7RkhUZrrdOqPFfwFjN+s5cr5gRlXSFMf07D6DU
	 J43hcZaiIgXd+MRixWWiLeG7zm0rKig5IxBsfypdnWS7CsGrf4Usce6cTlJ43f89Oq
	 PZDhQC/nfJQif7EhsdqG+bRnXnvt9P9wgNWfe8OEKdDfO1TcgBebmtp7frVVX3uRSr
	 KzffleytmUW6W+PM9CBn3xIq/KGhjfyIKSe2+baze/OyBPWaD+NOe5LQiyIFnK3t+f
	 12YCc/rnqlrVIsOaV2xC4eYRWBFvdxgkdZCSxrsHr5Q+1eWgkpK4EhCzrZxGJ8ErTv
	 p+MNXk6AXUWtg==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 517BAC909E
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 15:05:44 +0000 (UTC)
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
Subject: [Build #34779846] armhf build of rdma-core 67.0~202612291250+git83cfbb8e0~ubuntu20.04.1 in ubuntu focal RELEASE [~linux-rdma/ubuntu/rdma-core-daily]
Message-Id: <179855674429.373133.432952901547015015.launchpad@juju-98d295-prod-launchpad-51>
Date: Tue, 29 Dec 2026 15:05:44 -0000
Reply-To: Launchpad Buildd System <noreply@launchpad.net>
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: d23e6706d0179560078824eebe7e68bf075cad29


 * Source Package: rdma-core
 * Version: 67.0~202612291250+git83cfbb8e0~ubuntu20.04.1
 * Architecture: armhf
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Component: main
 * State: Failed to build
 * Duration: 9 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+build/34779846/+files/buildlog_ubuntu-focal-armhf.rdma-core_67.0~2026=
12291250+git83cfbb8e0~ubuntu20.04.1_BUILDING.txt.gz
 * Builder: https://launchpad.net/builders/bos03-arm64-056
 * Source: not available



If you want further information about this situation, feel free to
contact us by asking a question on Launchpad
(https://answers.launchpad.net/launchpad/+addquestion).

--=20
armhf build of rdma-core 67.0~202612291250+git83cfbb8e0~ubuntu20.04.1 in ub=
untu focal RELEASE
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+build/34=
779846

You are receiving this email because you created this version of this
package.

