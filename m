Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777126;
	b=JlGgdYb0TXG7B0UlyeBT+Y3DtIrcytTPSquX77Ur8LUDmveEe0H3P+Arz7pLgFXgi0c+
	 ixxsqn0Tk2wS05dve9xGlT/fOmVdBnCjf02IDJCmgT0kzRt8/l5RkwEoZqCjN0RQOLzot
	 NtrUymTEjOrykH6/1LhEZNxp9MDhRKzeIpvw7wd0zgoKpwKgoRKXH02Ic5aRaBcLBU5LQ
	 pMQNMBFhakSgo+D8/7gf2O254blcSgNvjfqyZCoAFoAIEfyTC9bmS81cKJlyGfMEkGxYE
	 /HaGl3InG6UeNvltjhbftqDPO1t2kaBa4MM3fPrDGNUq9P4tWN3nSXXuYvVMcgaFO0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:To:From:Subject:
	 Message-Id:Date:Reply-To:Sender:Errors-To:Precedence:X-Generated-By:
	 X-Launchpad-Hash;
	bh=XY/gyRyFvhCIkre43XNJj8mhx+PkWW2whreoFIesqec=;
	b=btAd0dlcreVX4xn1Uv98XfhUZW/wQeXmPdClKxmAuEbaIQKiTRI2naieSkFwhdUuwNCz
	 p6W8Z569zyV9ELs+pY8MQ1BK5Wt2g3KZz4Pww0cQ9+wzs91Qp33/4yhIPfB+3kO6KSDbm
	 Ufvjhk4vmJB+ICz6OuSdhLACUUTzJyrwash8V4tyvZLvxH82LjZtfRxoWEDeZlUFPwSeE
	 jHMSk6uuABsG0vIpBSSshW3CdwACy1+kUutN70CWB2FPOjoC3/oHB4mhdaCXG6NRTG40v
	 WFasvmSY0H80KYk2zSC99iOuFKYtDiexl9aZAwDkxIQK1yN5xio89XSTLMfN5duWNMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=E6kKeQX0;
	arc=none smtp.remote-ip=185.125.188.251
Received: from smtp-relay-services-1.canonical.com (smtp-relay-services-1.canonical.com [185.125.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9993E606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9993E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=E6kKeQX0
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-1.canonical.com (Postfix) with ESMTPSA id 10C673F1EA
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1797777118;
	bh=XY/gyRyFvhCIkre43XNJj8mhx+PkWW2whreoFIesqec=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=E6kKeQX04EB3V/Rptes0Ak3TuI+zWwI7KPsa+NyRLNmNhyTqyCOSOxII4H9ZGt/4L
	 DSA/XZR8XT+wsNGveq71TnVvypeHjEB1sL+sTUdSMD7yInmUnPWEx8OVxsT4pBjf56
	 aDQD9Nh1cFHKSRrjd+zxPr0kwbdIMCt6lg3w1D++e6/AZQVREkDYxduZZqF/PoiyAH
	 RBMZpMsinhYMoDN0uhF03IH8VSefUk1Jet60INWDepVjNFIBq+0bVcfY15rWZB3jNJ
	 bdwc5RnY/WRZkI+dkYQynzXlQyHZu2EqXO9EyiC9sYNT4UYcxmLJiyaPfnapk9TizJ
	 MOGhHEuh4PWeg==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id E4ADFBD894
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 14:31:57 +0000 (UTC)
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
Subject: [recipe build #4131684] of ~linux-rdma rdma-core-daily in xenial: Dependency wait
Message-Id: <179777711790.345879.5204518970616532406.launchpad@juju-98d295-prod-launchpad-51>
Date: Sun, 20 Dec 2026 14:31:57 -0000
Reply-To: noreply@launchpad.net
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="44e4c115ebd285b1a699609fb573427d64593d81"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: 7c227ab2d1769fbeeeae63921e6b1f7cc2714f26

 * State: Dependency wait
 * Recipe: linux-rdma/rdma-core-daily
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Distroseries: xenial
 * Duration: 2 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+recipebuild/4131684/+files/buildlog.txt.gz
 * Upload Log:=20
 * Builder: https://launchpad.net/builders/lcy02-amd64-017

--=20
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+recipebu=
ild/4131684
Your team Linux RDMA is the requester of the build.

