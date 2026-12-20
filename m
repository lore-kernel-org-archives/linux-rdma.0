Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778453;
	b=mJJmnrZv1oJjFU3t3sFx1cg6asunbZgbvd9DqIxdZ/FFbyYuJGBLxldeUa580Pv5YuxZ
	 jYz3BvXS9C+OuXIkQUJ5qPcftMNEgWG/EBzVKqkjvQBhW+JOToIvheBGXo/ze6B2T8411
	 5QmPEpg44M8EyNYYIrJLptB1wGS3X95LOgrGnh1C/p6kdIoBwH+RlPsRoUAyX7z2+tj3L
	 Tbk2pOzSDmlHxPnTy4CggziI41Uvb6SWTIgFJtGAgJy+zOLurIdaGgdcjS/ouDLZjx6QT
	 v+IIm0AmrNiETxrTUpwheOPAur5m3tDrv7DLFRz3U7s+MmYFl1Z63nTEY85yhEotTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778453;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=wf35gzWii8SJ3A/wULT6P+R6r/+B9+IEARypX30FuNk=;
	b=Yi8E4d94/GA9+7wkjio9W/M39SaT5THqnPH/8RdkB7SOfZq8uWtJLhtQ4RMzzJJwR3lY
	 iN4ieyr8hT4wkuqBp+dx7INHdl6LkpIZeV29svaY9pLSAS+8KFFnicBb/xUL2q7FHAv6E
	 pAiVIY/W0kE8ZiJKZKD1pjtHtiF50S0TMsgnMiuiaVACB//Y9BiH7RC1o5lC+WWGJQpaY
	 mXGpR20cLd47mebKM6EznnxQXOxFmRMJVr0MXCdCL9f9mtEAUlCkKfOu0Rsf2kQ+VMHz4
	 9HtbNxmXFKdWKLwC84Rj+bjulc0wN4dO+I3wILN4KJaK+Syy+b0mte87JnonbtogSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=o4auIa68;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58E57606A332;
	Sun, 20 Dec 2026 14:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E57606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=o4auIa68
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 9999020B7166;
	Sun, 20 Dec 2026 06:54:04 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9999020B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797778445;
	bh=wf35gzWii8SJ3A/wULT6P+R6r/+B9+IEARypX30FuNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o4auIa68MQEvAJCoKvCoTjjEiw80JVEpmS1ZzefJjWKSVfTc5eNGhPrFMMQTqYPDC
	 1BVjm/brcKfQOsfCLSpK0jwwyMoNzDoehIyTHYMITx6a26G4M6Sv8ibRK6tcSA9R0q
	 lbza61ftamRoGa4K15mJthDT2hVwVpxVXS/9D/nE=
From: Wei Hu <weh@linux.microsoft.com>
To: netdev-bot+sashiko@kernel.org
Cc: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	weh@microsoft.com
Subject: Re: [PATCH net-next v17 1/4] net: mana: track when the HWC has been handed to the PF
Date: Sun, 20 Dec 2026 14:54:00 +0000
Message-ID: <hwc-v17-sashiko-reply.2734944c348ad250bc89a6d56bbe5f79.p1@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179772750512.3147.10701443346520722981@kernel.org>
References: <hwc-v17.47d894491436d81db492091cf21791e8.1@linux.microsoft.com> <179772750512.3147.10701443346520722981@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thanks for the review.

> The commit message describes several bug fixes. Should it also carry
> Fixes: tags and Cc: stable?

This patch prepares HWC ownership tracking, cq_table staging, and
teardown ordering for the net-next concurrent-HWC series rather than
targeting net/stable as separate standalone backports. Keeping it intact
in net-next avoids splitting tightly coupled prerequisites.

> Is this comment accurate on the normal teardown path?

Good catch. On the normal teardown path, mana_hwc_destroy_channel()
already deregisters the EQ IRQ and completes an RCU grace period before
calling mana_hwc_destroy_cq(), so the second mana_gd_deregister_eq_irq()
call inside mana_gd_destroy_eq() returns early.

In v18, we update the comment in mana_hwc_destroy_cq() to state
concisely that it destroys the parent EQ before freeing the CQ and
comp_buf, matching both normal teardown (where the caller has already
deregistered the EQ IRQ and drained RCU) and the mana_hwc_create_cq()
error path as well as Patch 4's deferred HWC EQ IRQ registration.

Regards,
Wei
