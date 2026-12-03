Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297402;
	b=s57Y8BgjNmAjMBzbsvJ7wo1z+CI97/q4DPCKE+/FfeSMHd1PgKM7ziymaCsfT1DaxvWb
	 mG0fkn/XOAJsVOi3GG8mTxAXgQfkHoFTL6SJLEyTRkPCMMtjjO2uENkv+LHmW3Pda/q7p
	 ZVVgyuAPjOxXPlf5RGsvYeHpOjVSFcmFRTqtegP28ejpODqmouuXt/N4o4WqDVrIM/J8G
	 dsi33KuLj7B04TvEeWJRnsUPmym9zBc/VTEvqGgcaYrjUj7Js69LUYLE0CQ1O8X/Cdz4V
	 phTi0/A2Vf8bKTVLyk0eB0+xucu+TOUkiz97ta03mTSmYkGSf/yIp+e38mOArJXDtwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297402;
	h=Received:From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=ZfkwoGahicybfDCMDIDCey1IUc8NUKyAgR9zbeT6g4E=;
	b=S1SXkUo/fzI2qi/ObJz90q3Jwykpf2M8k6GHi5dp+ZSWzvJddbngBlVQjUQ3bDpQ2jYb
	 S/Bo3N3uVx2UGxDLwzypjsw8elF/hmis9fTrELN7tpd+NU3I+VQsahFQ+JW9f4Rta4xlG
	 nNSrNnRykjE5st6z6PG7J4SopKIE3ImGtKKqvBuX1H9hhpeAet7Z/fAKAXDPf05fRjpvu
	 1fEPEjl3o+TzjvJCA9n/gSwQ6Xt9v0lCFtiQKdoGHB4Ij4HVgntFGyobq8H27fx/5lQde
	 fFfHkSJnFiYxik5HIaEo/tPuSpE+sU2z6rJLVEuYxwv/A6Cw6l8NhCsR7F0whdRtsHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4F5606A330;
	Thu,  3 Dec 2026 11:30:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1D61F000C1;
	Thu,  3 Dec 2026 11:30:01 +0000 (UTC)
From: Leon Romanovsky <leonro@nvidia.com>
To: linux-rdma@vger.kernel.org, Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, "Nikhil P. Rao" <nikhil.rao@amd.com>, 
 Arun Kumar Prakash <ArunKumar.Prakash@amd.com>, 
 Abhijit Gangurde <abhijit.gangurde@amd.com>, 
 Allen Hubbe <allen.hubbe@amd.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261202-b4-ionic-revert-admin-timeout-v1-1-78e2e5bca44b@nvidia.com>
References: <20261202-b4-ionic-revert-admin-timeout-v1-1-78e2e5bca44b@nvidia.com>
Subject: Re: [PATCH rdma-next] RDMA/ionic: Revert the admin queue timeout
 increase
Message-Id: <179629739824.956193.11965141710385081730.b4-ty@b4>
Date: Thu, 03 Dec 2026 13:29:58 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Wed, 02 Dec 2026 12:09:02 +0200, Leon Romanovsky wrote:
> This reverts commit f3085f053e5e616e301190dc41c8c19afb953038.
> 
> The RDMA change raised IONIC_ADMIN_TIMEOUT from two to five seconds.
> In linux-next this conflicts with net-next commit 54b7ae13fea9
> ("RDMA/ionic: Use the ionic command timeout for the admin queue"),
> which removes IONIC_ADMIN_TIMEOUT and uses the device command timeout.
> That timeout already defaults to five seconds.
> 
> [...]

Applied, thanks!

[1/1] RDMA/ionic: Revert the admin queue timeout increase
      https://git.kernel.org/rdma/rdma/c/5f53e92731b71f

Best regards,
-- 
Leon Romanovsky <leonro@nvidia.com>

