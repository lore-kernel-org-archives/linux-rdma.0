Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760604;
	b=oBVgjZ/yunGW83NFskYerhHWlKfcoqsdCqWxAqB5SrqkGJMumRFJksPwUosVv3G/LzHF
	 S6lfyakfv/i9mP2KkJNQdKta6CD5NOw28sEntDr/KQ5Qnc/YGfQLAhJHPdvtb44RQybiX
	 1zemZEfO2nN214PJlKFqyjcZ/+NFN5k7gXCdMYpB8YL+NFMtDPxhWTdEGnwagCD7C7ROc
	 3RBkzCEWDDXWrg4qwQxwBUMk7vPG+9iwmm+K4o/i0D4l+IHjKCgrl/mQrkNfPNmuqsuJt
	 gkoTeFX/k6dstyrv63VSx2SdYWuUFOgeSifUhYB2uZ6SikgScBloob0UyPC/if5RyyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760604;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NybpLYAndRr/WVgIghwvssozfX7OdMOYm4br43DYKb4=;
	b=4gGdYIZHLwkochy4h9SGksFx2Dkgc82YtDSVoXfqa7ZC0T/EAusVaxQmsIv60lkPSIYV
	 RC2EWxieLhHmgn3VFSTmwu3AzxVFiAg6c9WXLCW9TjZRWWsTiGdhjFb0mU1PI2uKQgL7z
	 L7K1qCvbTWepQSyoU7WCHp1gLTVJnm50Znw8MUA0UgWQiQ5+6/anXQVm7FJGNuaKs8VWC
	 J4cTovb+XyxZCRj97u4cqJMphQGX23qOqdY6IUGWxEN7z6GVaDt/1wOFr7E/g15HdFvep
	 64MMqs26wlK2q3IJbReLFp0bBg2uoXiR4Iol5yy32/OhgHnSYpA1F2LIzeI385J9vrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPluL0kc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D84606A338;
	Sun, 20 Dec 2026 09:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPluL0kc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408601F000DB;
	Sun, 20 Dec 2026 09:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760604;
	bh=NybpLYAndRr/WVgIghwvssozfX7OdMOYm4br43DYKb4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NPluL0kcuu3FVlAfBD6OSrfCFl1pD8syQC1KL1LZoDEAqRuplphZXavfKXsF7/rx7
	 YU1bIhXwvoP9ESvVr3OwP7K/cUMPDHcNySI4yixon4cCi2FY+JWWQ4723Lh7knTjYe
	 j+BzzPXPyZXDsd7JTYHGqWPbiSg9MiK9FB+EMULTwg4xMc8QXlxgWk1EWOl6GqCJvA
	 MJrkmQLf0VslDsLKhjyNkJbDkxurc0JBf/Agt8/D68q55ME79PLQLkpo9dNh+NntRk
	 UkAa83tQN0LaD/2XsTgKpQufu9ofB/kploBWuvVum23mE4N3UQYW3SPF6Ql7O7Aze3
	 eIiF+x5YrNFGA==
Date: Sun, 20 Dec 2026 11:56:39 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Jiri Pirko <jiri@resnulli.us>,
	Etienne AUJAMES <eaujames@ddn.com>, Parav Pandit <parav@nvidia.com>,
	zhenwei pi <zhenwei.pi@linux.dev>, Rosen Penev <rosenp@gmail.com>,
	linux-rdma@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/core: keep the GID table alive for GID
 entry references
Message-ID: <20261220095639.GB21659@unreal>
References: <20261216105522.79998-2-mjambigi@linux.ibm.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216105522.79998-2-mjambigi@linux.ibm.com>

On Wed, Dec 16, 2026 at 04:25:23PM +0530, Mahanta Jambigi wrote:
> free_gid_work() re-derives the GID table from
> device->port_data[port].cache.gid. A client can hold a GID attribute
> reference (rdma_get_gid_attr()/rdma_hold_gid_attr()) past device
> unregistration; release_gid_table() warns about the entry and frees the
> table, and gid_table_release_one() then clears cache.gid. When the
> client later drops its reference, the delayed free_gid_work() runs
> without a table and dereferences NULL in mutex_lock(), panicking the
> kernel.
> 
> Give the table a reference count, store it in the GID entry and take a
> reference for every entry. release_gid_table() drops the owner reference
> and the table is freed when the last entry is freed, after the table
> lock is dropped in the work path. The release-time leak scan runs under
> table->lock so it cannot race a concurrent entry free, and the work uses
> entry->table instead of looking it up through port_data. The dev_dbg()
> in the free path is dropped: it dereferences the device, which may
> already be freed when the delayed free runs.
> 
> Found by code inspection; reproduced by holding a GID attribute
> reference across device removal: the release reports the GID entry ref
> leak and the delayed free oopses in mutex_lock().

So WARN_ON() did its job and caught a bug in the caller?

You're adding code that masks bugs in the caller, as your reproducer
demonstrated.

Thanks

> 
> Fixes: b150c3862d21 ("IB/core: Introduce GID entry reference counts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> ---
>  drivers/infiniband/core/cache.c | 42 +++++++++++++++++++++++----------
>  1 file changed, 29 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/infiniband/core/cache.c b/drivers/infiniband/core/cache.c
> index 647a547e2d7f..3c65e989bd4a 100644
> --- a/drivers/infiniband/core/cache.c
> +++ b/drivers/infiniband/core/cache.c
> @@ -84,6 +84,7 @@ struct roce_gid_ndev_storage {
>  
>  struct ib_gid_table_entry {
>  	struct kref			kref;
> +	struct ib_gid_table		*table;
>  	struct work_struct		del_work;
>  	struct ib_gid_attr		attr;
>  	void				*context;
> @@ -97,6 +98,7 @@ struct ib_gid_table_entry {
>  };
>  
>  struct ib_gid_table {
> +	struct kref			kref;
>  	int				sz;
>  	/* In RoCE, adding a GID to the table requires:
>  	 * (a) Find if this GID is already exists.
> @@ -234,14 +236,18 @@ static void put_gid_ndev(struct rcu_head *head)
>  	kfree(storage);
>  }
>  
> -static void free_gid_entry_locked(struct ib_gid_table_entry *entry)
> +static void free_gid_table(struct kref *kref)
>  {
> -	struct ib_device *device = entry->attr.device;
> -	u32 port_num = entry->attr.port_num;
> -	struct ib_gid_table *table = rdma_gid_table(device, port_num);
> +	struct ib_gid_table *table =
> +			container_of(kref, struct ib_gid_table, kref);
>  
> -	dev_dbg(&device->dev, "%s port=%u index=%u gid %pI6\n", __func__,
> -		port_num, entry->attr.index, entry->attr.gid.raw);
> +	mutex_destroy(&table->lock);
> +	kfree(table);
> +}
> +
> +static void free_gid_entry_locked(struct ib_gid_table_entry *entry)
> +{
> +	struct ib_gid_table *table = entry->table;
>  
>  	write_lock_irq(&table->rwlock);
>  
> @@ -265,8 +271,14 @@ static void free_gid_entry(struct kref *kref)
>  {
>  	struct ib_gid_table_entry *entry =
>  			container_of(kref, struct ib_gid_table_entry, kref);
> +	struct ib_gid_table *table = entry->table;
>  
>  	free_gid_entry_locked(entry);
> +	/*
> +	 * del_gid() only runs while the device owns the table, so dropping
> +	 * the entry reference here cannot be the last table reference.
> +	 */
> +	kref_put(&table->kref, free_gid_table);
>  }
>  
>  /**
> @@ -281,17 +293,17 @@ static void free_gid_work(struct work_struct *work)
>  {
>  	struct ib_gid_table_entry *entry =
>  		container_of(work, struct ib_gid_table_entry, del_work);
> -	struct ib_device *device = entry->attr.device;
> -	u32 port_num = entry->attr.port_num;
> -	struct ib_gid_table *table = rdma_gid_table(device, port_num);
> +	struct ib_gid_table *table = entry->table;
>  
>  	mutex_lock(&table->lock);
>  	free_gid_entry_locked(entry);
>  	mutex_unlock(&table->lock);
> +	/* the table may be freed here, after its lock is released */
> +	kref_put(&table->kref, free_gid_table);
>  }
>  
>  static struct ib_gid_table_entry *
> -alloc_gid_entry(const struct ib_gid_attr *attr)
> +alloc_gid_entry(struct ib_gid_table *table, const struct ib_gid_attr *attr)
>  {
>  	struct ib_gid_table_entry *entry;
>  	struct net_device *ndev;
> @@ -312,6 +324,8 @@ alloc_gid_entry(const struct ib_gid_attr *attr)
>  	}
>  	kref_init(&entry->kref);
>  	memcpy(&entry->attr, attr, sizeof(*attr));
> +	entry->table = table;
> +	kref_get(&table->kref);
>  	INIT_WORK(&entry->del_work, free_gid_work);
>  	entry->state = GID_TABLE_ENTRY_INVALID;
>  	return entry;
> @@ -443,7 +457,7 @@ static int add_modify_gid(struct ib_gid_table *table,
>  	if (rdma_is_zero_gid(&attr->gid))
>  		return 0;
>  
> -	entry = alloc_gid_entry(attr);
> +	entry = alloc_gid_entry(table, attr);
>  	if (!entry)
>  		return -ENOMEM;
>  
> @@ -776,6 +790,7 @@ static struct ib_gid_table *alloc_gid_table(int sz)
>  		return NULL;
>  
>  	table->sz = sz;
> +	kref_init(&table->kref);
>  
>  	mutex_init(&table->lock);
>  	rwlock_init(&table->rwlock);
> @@ -790,6 +805,7 @@ static void release_gid_table(struct ib_device *device,
>  	if (!table)
>  		return;
>  
> +	mutex_lock(&table->lock);
>  	for (i = 0; i < table->sz; i++) {
>  		if (is_gid_entry_free(table->data_vec[i]))
>  			continue;
> @@ -799,9 +815,9 @@ static void release_gid_table(struct ib_device *device,
>  			  dev_name(&device->dev), i,
>  			  kref_read(&table->data_vec[i]->kref));
>  	}
> +	mutex_unlock(&table->lock);
>  
> -	mutex_destroy(&table->lock);
> -	kfree(table);
> +	kref_put(&table->kref, free_gid_table);
>  }
>  
>  static void cleanup_gid_table_port(struct ib_device *ib_dev, u32 port,
> -- 
> 2.50.1 (Apple Git-155)
> 
