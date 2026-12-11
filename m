Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019320;
	b=tPeLLddiOT1vt1K5zoUQGHS7R5ODIJ6Pk2lUdaTvIgLDYfV0NvKnZKQwv8D0abQZNuER
	 iEKDo6Vy2pUmDl3qpo3EH0v9zWexBMaa7hmgHyXUOS3rNrmlkTlDbKa4l/YHwoDfdXCTs
	 poEOV2rmKBOymZIKw2nGcVjWYzO+kCSaWLCsKcS2z93UObZgFkIXG08lzYUfsHeXfzJpj
	 djY31s7f/mXMsfq5tQ2m+y4NgiEAkl0gJNcmPKxeQ0vFwOLWW+1eyOdLgVrtPQQ+T7a5u
	 cT8SGBahXFhNuBn7hiaVEBqaIF1y0N8CISLRRrJkXQQC7AQEEI9dyr7/qiDfgVYeg3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yOjUVQNWt2gwtFo0GPd0K68xVxto1NaP9ksl+bwXUeY=;
	b=u9x5U0VzeOZVORYyg/o0gkQiOplwhvi1b7HwQ3w3FjOEPaSFzWnh0akmeFohA2V2LjBl
	 BoMzf+Ap1lkpMS8WirSWhDxNpHw/bHtiPqYhSJI7Pn4HJLXbmrwE2wBA6EZ7mYOaSJcoy
	 j1yFlaIXYGWYJMyy7GiIaZ7whrdtBWj0JduIz94J2bZT/2VHwU2TKnzVPAKLgS1FBCdFA
	 M9HC1RdY/HFskoZKHUXX9rsaOVsl2xpabh9oeiBEHTLAGxD7qeAW892btjIhF9Dgi/QAS
	 GINRaoHFId/WCMzB4oxp4cjujFknEF8RpN7WksRBQvULUF7fE7OBJPv+IJEneKv55kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMCmNiC5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B9A606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 20:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMCmNiC5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DCAC1F01562;
	Fri, 11 Dec 2026 20:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019319;
	bh=yOjUVQNWt2gwtFo0GPd0K68xVxto1NaP9ksl+bwXUeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SMCmNiC5Nsm+i7f0D0VsPkBlkykUl1mblfsSpQUF9Eyv0K68/4yz4IIjKLPLH3KyG
	 8JN2XEL8nrAx684tVt9JeJg9ZlAW37KdUx6LdSIXQlOR2GYFct+ko0rWX0wNWSbJ8q
	 IihQOKU88/CrSzmqkg49bjiKgmMATw1KigC8doOXIY1SDoxc0D5KaGYmcU4AGQveMe
	 MrrlGj4xRAEF6yvzbETUTxFQ5MfQNy5A9MWaLRCasNmLGt7vyLDIuwDh9j9O4x/iXV
	 s2XD2UcN5oCK/2pOPk2pPWBTraW0cEDb5Mg3fPp7dlP1KUACEgGEobAMpgbO/3mjX1
	 dQWdgK1Opb3vg==
Message-ID: <sashiko-outbox-264489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/3] fuse: reclaim unused inodes above a connection
 watermark
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lachlan MacKenzie" <lachlanmackenzie1234@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211-inode-budget-send-v1-1-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
 <20261211-inode-budget-send-v1-1-9558180a3c8e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:01:58 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] fuse: DCACHE_REFERENCED rotation aborts budget reclaim and
  raises budget_floor
- [Medium] fuse: unconditional num_inodes atomics and false sharing in
  struct fuse_conn
- [Medium] fuse: fuse_budget_work() drops reclaim on transient
  fc->killsb contention
- [Medium] vfs: super_reclaim_cached_objects() conflates SHRINK_STOP
  with zero progress
- [Medium] fuse: fuse_budget_work() ignores backoff floor and budget < 8
  lacks hysteresis
- [Medium] vfs: super_reclaim_cached_objects() scans all memcgs under
  fc->killsb
- [Medium] fuse: SHRINK_STOP from super_trylock_shared() poisons
  fc->budget_floor
--

commit 01bc631028189dd2de9d1cd33bc2ea1fa493664a
Author: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>

fuse: reclaim unused inodes above a connection watermark

This commit counts live FUSE inodes per connection and schedules a worker to
reclaim cached superblock objects when a configured inode watermark is
exceeded.

> diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> index e0992fcbcc554..74a028864e5df 100644
> --- a/fs/fuse/fuse_i.h
> +++ b/fs/fuse/fuse_i.h
> @@ -798,6 +798,27 @@ struct fuse_conn {
>  	 */
>  	struct rw_semaphore killsb;
> =20
> +	/** @num_inodes: Live guest inode objects on this connection */
> +	atomic_long_t num_inodes;
> +
> +	/**
> +	 * @inode_budget: Inodes this connection keeps before the least recently
> +	 * used unused ones are evicted (0: no budget). For servers whose node
> +	 * IDs cost a resource the guest cannot see, such as a host that holds
> +	 * an open file for every node ID it has handed out.
> +	 */
> +	u32 inode_budget;
> +
> +	/**
> +	 * @budget_floor: The count a pass left when it could not get under the
> +	 * budget, or 0. The work is not queued again
> +	 * until an eighth of the budget more have been allocated.
> +	 */
> +	atomic_long_t budget_floor;
> +
> +	/** @budget_work: Evicts down under the budget; queued by allocation */
> +	struct work_struct budget_work;
> +
>  #ifdef CONFIG_FUSE_VDAX
>  	/** @vdax_mode: Virtiofs DAX mode */
>  	enum fuse_vdax_mode vdax_mode;

[Severity: Medium]
Can placing these frequently dirtied fields directly in struct fuse_conn
cause false sharing with read-mostly hot-path fields, alongside atomic
contention when inode_budget is 0?

fuse_alloc_inode() and fuse_destroy_inode() unconditionally execute
atomic_long_inc_return() and atomic_long_dec_return() on fc->num_inodes even
when fc->inode_budget is 0 (the default), adding cross-CPU cacheline
contention on every FUSE and virtiofs mount.  Without cacheline isolation,
num_inodes, budget_floor, and budget_work sit directly between fc->killsb a=
nd
read-mostly fields such as fc->curr_bucket, which
fuse_writepage_add_to_bucket() reads on every writepage when fc->sync_fs is
enabled (the default on virtiofs).  Using a per-CPU counter (like VFS
nr_inodes) or cacheline-separating the budget fields would avoid this.

> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index 1868a9e22bc20..2a715ebc09ca9 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c
> @@ -81,6 +81,25 @@ static struct fuse_submount_lookup *fuse_alloc_submoun=
t_lookup(void)
>  	return NULL;
>  }
> =20
> +/*
> + * Count an inode in, and queue the budget's eviction when this one cros=
ses it.
> + * After a pass that could not get under the budget, wait for an eighth =
of the
> + * budget more: a mount with more inodes in use than its budget does not=
 run
> + * the shrinker for every lookup.
> + */
> +static void fuse_budget_count(struct fuse_conn *fc)
> +{
> +	unsigned long n =3D atomic_long_inc_return(&fc->num_inodes);
> +	u32 budget =3D READ_ONCE(fc->inode_budget);
> +	unsigned long floor;
> +
> +	if (!budget || n <=3D budget)
> +		return;
> +	floor =3D atomic_long_read(&fc->budget_floor);
> +	if (n > floor && n - floor > budget / 8)
> +		queue_work(system_dfl_wq, &fc->budget_work);
> +}

[Severity: Medium]
Can concurrent allocations while fuse_budget_work() is running defeat the
budget_floor backoff and trigger a redundant scan?

kworker                         CPU1
fuse_budget_work() starts
  WORK_STRUCT_PENDING_BIT clear
  (budget_floor is still 0)
  scanning mounts...
                                fuse_alloc_inode()
                                  fuse_budget_count()
                                    queue_work(&fc->budget_work) <-- re-arm
  atomic_long_xchg(..., n)
  returns
fuse_budget_work() runs again   <-- ignores budget_floor, rescans

While the worker is running, every concurrent allocation hits queue_work()
(with IRQ save/restore and atomic bit ops) and re-arms a second run.  Becau=
se
fuse_budget_work() only checks before <=3D budget on entry without checking
fc->budget_floor, that second run immediately performs a redundant full sca=
n.

Also, when inode_budget is 1..7, budget / 8 truncates to 0, leaving no
backoff hysteresis in fuse_budget_count() and no headroom below budget in
fuse_budget_remaining().

[ ... ]

> +/* Recheck the live inode count even when VFS reported progress on dentr=
ies. */
> +static void fuse_budget_work(struct work_struct *work)
> +{
> +	struct fuse_conn *fc =3D container_of(work, struct fuse_conn, budget_wo=
rk);
> +	u32 budget =3D READ_ONCE(fc->inode_budget);
> +	struct fuse_budget_scan scan =3D { .fc =3D fc, .budget =3D budget };
> +	unsigned long before =3D atomic_long_read(&fc->num_inodes), n;
> +	struct fuse_mount *fm;
> +	int round;
> +
> +	if (!budget || before <=3D budget)
> +		return;
> +	for (round =3D 0; round < 8; round++) {
> +		bool progress =3D false;
> +
> +		if (!down_read_trylock(&fc->killsb))
> +			return;

[Severity: Medium]
Can down_read_trylock(&fc->killsb) silently drop a reclaim pass on transient
submount activity?

fc->killsb is taken for writing not only during final connection teardown,
but also whenever a submount is attached in fuse_get_tree_submount() or a
non-last submount is removed in fuse_mount_remove().  Returning early drops
the pass, including a fresh check queued by fuse_set_inode_budget(), leaving
excess inodes unreclaimed on an otherwise quiet mount.  Blocking on
down_read(&fc->killsb) like fuse_epoch_work() should be safe here, since
super_cache_scan_sb() only trylocks sb->s_umount and fuse_mount_remove()
releases fc->killsb before fuse_conn_destroy() calls
cancel_work_sync(&fc->budget_work).

> +		list_for_each_entry(fm, &fc->mounts, fc_entry) {
> +			if (!fuse_budget_remaining(&scan))
> +				break;
> +			if (fm->sb && super_reclaim_cached_objects(fm->sb,
> +								   fuse_budget_remaining, &scan))
> +				progress =3D true;
> +		}
> +		up_read(&fc->killsb);
> +		if (!progress || !fuse_budget_remaining(&scan))
> +			break;
> +	}

[Severity: High]
Can DCACHE_REFERENCED dentries cause fuse_budget_work() to abort on round 0
and raise fc->budget_floor without reclaiming anything?

FUSE sets drop_inode to inode_just_drop, so unused inodes are never placed =
on
sb->s_inode_lru and stay live solely while pinned by cached dentries on
sb->s_dentry_lru.  Any cached dentry accessed a second time (such as stat
followed by open) gets DCACHE_REFERENCED set in retain_dentry().

When super_reclaim_cached_objects() scans at most SB_SHRINK_BATCH (1024)
entries, dentry_lru_isolate() clears DCACHE_REFERENCED and returns
LRU_ROTATE, consuming the scan count without incrementing the isolated coun=
t.
If the first batch at the LRU head is all referenced, prune_dcache_sb()
returns 0, progress stays false, and fuse_budget_work() breaks out on round=
 0
and raises fc->budget_floor to n instead of scanning past the rotated
dentries as do_shrink_slab() does.  With inode_budget above 8192, each
subsequent budget / 8 growth adds more referenced dentries than one batch
rotates, letting cached inodes and host descriptors grow well above the
watermark.

> +	spin_lock(&fc->lock);
> +	if (fc->inode_budget =3D=3D budget) {
> +		n =3D atomic_long_read(&fc->num_inodes);
> +		if (n > budget && round =3D=3D 8 && n < before) {
> +			/* More to do. Give unmount a turn between work items. */
> +			atomic_long_set(&fc->budget_floor, 0);
> +			queue_work(system_dfl_wq, &fc->budget_work);
> +		} else if (n > budget) {
> +			/*
> +			 * Publish the floor before resampling the count. A
> +			 * concurrent destroy either sees this floor or is
> +			 * accounted for by the read after the exchange.
> +			 */
> +			atomic_long_xchg(&fc->budget_floor, n);
> +			fuse_lower_budget_floor(fc, atomic_long_read(&fc->num_inodes));

[Severity: Medium]
Does a SHRINK_STOP from super_trylock_shared() poison fc->budget_floor?

When sb->s_umount is transiently write-locked (for example during remount or
fsfreeze), super_cache_scan_sb() returns SHRINK_STOP and
super_reclaim_cached_objects() returns false.  Unlike down_read_trylock()
failing on fc->killsb, this breaks out of the round loop and publishes
fc->budget_floor =3D n for an unscanned mount, suppressing further reclaim
until budget / 8 more inodes are allocated (or indefinitely if the mount is
idle after a policy update).

> diff --git a/fs/super.c b/fs/super.c
> index c5a0658f7aaf3..74caf6f36c773 100644
> --- a/fs/super.c
> +++ b/fs/super.c

[ ... ]

> +bool super_reclaim_cached_objects(struct super_block *sb,
> +				  unsigned long (*remaining)(void *), void *data)
> +{
> +	struct mem_cgroup *memcg =3D NULL;
> +	bool progress =3D false;
> +	int nid;
> +
> +	if (memcg_kmem_online())
> +		memcg =3D mem_cgroup_iter(NULL, NULL, NULL);
> +	do {
> +		for_each_node_state(nid, N_NORMAL_MEMORY) {
> +			struct shrink_control sc =3D {
> +				.gfp_mask =3D GFP_KERNEL,
> +				.nid =3D nid,
> +				.memcg =3D memcg,
> +				.nr_to_scan =3D min_t(unsigned long,
> +						    remaining(data), SB_SHRINK_BATCH),
> +			};
> +			unsigned long ret;
> +
> +			if (!sc.nr_to_scan)
> +				goto out;
> +			ret =3D super_cache_scan_sb(sb, &sc);

[Severity: Medium]
Can scanning every global memcg and NUMA node unconditionally cause
sb->s_umount and fc->killsb contention on guests with many cgroups?

Unlike shrink_slab_memcg(), this iterates every memcg in the hierarchy
(including offline dying memcgs and ones with no objects on sb) across every
N_NORMAL_MEMORY node without checking mem_cgroup_online() or whether the
domain has cached objects.  Each call takes and releases
super_trylock_shared(sb) and still calls prune_dcache_sb() and
prune_icache_sb() with nr_to_scan =3D 1 on empty domains.  Because
fuse_budget_work() holds down_read(&fc->killsb) across all mounts for the
entire scan, this can stall concurrent unmount (fuse_mount_remove()) and
submount creation (fuse_get_tree_submount()) waiting for
down_write(&fc->killsb).

> +			if (ret =3D=3D SHRINK_STOP)
> +				goto out;
> +			if (ret)
> +				progress =3D true;
> +			cond_resched();
> +		}
> +	} while (memcg && (memcg =3D mem_cgroup_iter(NULL, memcg, NULL)));
> +	return progress;
> +out:
> +	mem_cgroup_iter_break(NULL, memcg);
> +	return progress;
> +}

[Severity: Medium]
Should super_reclaim_cached_objects() distinguish SHRINK_STOP from scanning
all domains with zero freed objects?

Returning bool collapses a scan aborted on transient sb->s_umount contention
into the same false result as finding zero reclaimable objects across the
superblock.  Returning an explicit status (such as -EAGAIN or an enum) would
let callers avoid treating a skipped scan as a reason to back off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-inode-budg=
et-send-v1-0-9558180a3c8e@gmail.com?part=3D1
