Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473682;
	b=bFcQSx0zoV/ow9rBIrNWURix7R2zTjti3gKA7rBppLOlvpM/YYNUt4lxSdslrsX5oqAu
	 KNn2ee5dyzGYl2fBvdwRmP0L04f9QTuj/ZHxmxHFnmnb03pZI3Rr11tKNxoIffqxdT1Qb
	 JV93xD9RFRjHShxepKNlLpzxkrooQwaeIrpl8bIK+AL4cT7n5WA2YjIUGL1IeLioCGeP/
	 yZwnNeiLHKdaI1eZzJ9uW5UacFOhjRaTisMqrlhqu7fYkKpzUatw7n3Jyp89S148j9nOO
	 2ZaPq8XRKN36mYTdNH/dHxM/ZmnBJZnlIt5z16QNT5IT8/7Tz/IEfY9TYtX446egzRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:To:From:Subject:
	 Message-Id:Date:Reply-To:Sender:Errors-To:Precedence:X-Generated-By:
	 X-Launchpad-Hash;
	bh=UXnS4XP02R7pSXM8L/S0RpANZ7awz2rWuLdmOybWaLI=;
	b=Mt9mS9lrnlKZAXfjs/EFktMcJWmHe+aM+QnjnV7Si9YG1On/iKMZGWJfqnRbZxuJ16Q2
	 BYUJgK0KJd/cxpHUlqkcPQrDDim40aiKOX6IE1S7LqU4IMx+IavuFdV1ezyIxgjkgK3CZ
	 Pi3irDwcJM86TJPr8OTZchOiNvCQpQVrhTGs7Lxn+VbdL0bVp6+w51tJaHWeh8FMVfVa3
	 2oNCqzKCiyMJ1176KNUhdeuLHkWGJeXjAVjBoyqua++YF5O5fzpv8ryBnHYkIZLpBKf11
	 thfV8EDo89xB8/m7VEphlQCaQ8dczlYVtm25wZgTxsT2WD6rr4oYifoKVyBflsnShIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=irvO7Gel;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2717606A68B
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 16:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2717606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=irvO7Gel
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id CB76A425BE
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 16:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1798473672;
	bh=UXnS4XP02R7pSXM8L/S0RpANZ7awz2rWuLdmOybWaLI=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=irvO7Gel18KV9MWg6+rhJA1XxZ7wbjUdP0Cn8oW3SO53/LDELGvcZc5NQRntEazyq
	 lGQA20B7wQzbvwhiOKNrEa8rFDO49mJQ//teI4MC2VSeu5CJRyLezgdN/PvUZPi84C
	 QZKgNJll7pjFNpuEai0qoYeUn3eHYDZV7cutt92lo9ZroRAQBGdDovV+UOzJVGZRa8
	 v4R28E0Q/Y1i1pS20hoYth9kdawXZrj0+PbWJ0Sa+N7jlaWqniw+RdHj3Cwzl/5uab
	 7HeVUsQ9cgEJsK6HEm1iBc4fGUiI0g/I/x8l2pxZt+FxHWmcPRTqQENklICCqoodzN
	 eUNuk6QSgCR5w==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id BA291C909E
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 16:01:12 +0000 (UTC)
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
Subject: [recipe build #4135132] of ~linux-rdma rdma-core-daily in xenial: Dependency wait
Message-Id: <179847367272.1866717.17946574080851190436.launchpad@juju-98d295-prod-launchpad-51>
Date: Mon, 28 Dec 2026 16:01:12 -0000
Reply-To: noreply@launchpad.net
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="b2cb2934c99fe58e62017e9e65b9bb84cfe1d7d8"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: 546a91917dc44e6aad72248ae5485ecf34cab172

 * State: Dependency wait
 * Recipe: linux-rdma/rdma-core-daily
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Distroseries: xenial
 * Duration: 7 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+recipebuild/4135132/+files/buildlog.txt.gz
 * Upload Log:=20
 * Builder: https://launchpad.net/builders/lcy02-amd64-023

--=20
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+recipebu=
ild/4135132
Your team Linux RDMA is the requester of the build.

