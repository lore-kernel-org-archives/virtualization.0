Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595083;
	b=CI0MrIdmNVZZ8cCaVmBc/uxR2Qotg0TEDXeOl0UpYFfglwUgGacjCxEsqS/+hKC0yywg
	 LN+jbhYdoaChUHStuwOZRFiP6kVeGe73Shd3qt29BHmkJ2NOIU3JGMz4HfElUfDOb8b0f
	 besSKMqWM6YsWZapIJq+y7T2EfGxPufqDYsxjwfPCsrEpVsWXhLJdz3oqn3brYB8EYuT6
	 mIjzzK00viMkaBHWOhsTx6d4Gzvj/h+a/B6+7XWvJI8bZybiO35dgtYM/+wTCK0uw03Fm
	 MSwVU8l+OvplbxPXoPmWgJBxhA8/stJJ6b8rtO2RqNJsVgLVtg2JJCOaLyc/KTsaWnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595083;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5Rs9YkJwfdx4qiPxh8+x2Jt105mQAWjZruFfcuKPSHo=;
	b=5gCOw6aggcQVHxkapXBQGiink45D2uXezEj9RjQXj5t6ekeGTzzWQFsWuifbVr67qdyr
	 o0SRerB4tqQ3rP/KNXcmV9LwrzKJfu+DW1HgRHnwpiCz/1zWTE1jtzZSwVXEoFYtMvJ7J
	 2yDqcmeRTwucoO2cQsXb7dXBdbb2VcE6dt59VxHXjmd9w131oXDHDyE5Xl2BQaUxrNpK+
	 +EiCWxfY6lTVjirv/KFou/HaXVq2NtbGeSVy065gsOyVMDuZn0HoF7ALEu7LlHgJf4S1s
	 NXSOr9Ciw9yTpymNET3KkqmEVSke/grQVi2A3Y5hKmP2ug4alGYEIMdH/frbQ1QZohA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="C/b5Q+sP";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC05D606A687;
	Fri, 18 Dec 2026 11:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC05D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C/b5Q+sP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797595083; x=1829131083;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5Rs9YkJwfdx4qiPxh8+x2Jt105mQAWjZruFfcuKPSHo=;
  b=C/b5Q+sP407GfUrB7tTgMAbSqW+Aq4uDg+g62GgCbxN1rmachBVi/W5n
   SibDqShb3W/OZFTT1V6OUnwVbl7e0zY/MhCm4ulOYK+N6yMqUmTuy1Z2K
   mpJ6u5DWdGevvbTRNIx7aJaX6fUi29OoSLKDLrsBMnH1CjiW6bhJS9I6o
   vKZsoWMV8QHiCpu3Zkz+hVL+I9yuEXtemAZS57skDJ4o1Dz3PGrm9zDHZ
   GI8orU5/+0C+96bSILdrB7diOWg+JQEwEiGw873Xkaj1tHVeXCGy+yrH4
   hSA+KQEL7vueJEllzeZKzsXdjlTZIjfSXRLtwL8UhBZ0h5ovblrfh0cE8
   w==;
X-CSE-ConnectionGUID: k7xEq1ImRhGUiT19VPMCwg==
X-CSE-MsgGUID: wYft/XE9Q4aWchG7JRHTSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6619880"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6619880"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:58:03 -0800
X-CSE-ConnectionGUID: NzSsrk0QRrqBiRhBP5BFHQ==
X-CSE-MsgGUID: lqo6StHoTyqoSSDVp/c2Sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17873799"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 18 Dec 2026 03:58:00 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeWay-000000004av-3XBn;
	Fri, 18 Dec 2026 11:57:56 +0000
Date: Fri, 18 Dec 2026 12:57:15 +0100
From: kernel test robot <lkp@intel.com>
To: Jasper Wise <jaspwise@amazon.co.uk>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	linux-kernel@vger.kernel.org, virtualization@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, nh-open-source@amazon.com,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH v3 09/14] virtio: add a device memory buffer region
 allocator
Message-ID: <20261218124949.LPBpryBK-lkp@intel.com>
References: <20261217161924.1174113-10-jaspwise@amazon.co.uk>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217161924.1174113-10-jaspwise@amazon.co.uk>

Hi Jasper,

kernel test robot noticed the following build errors:

[auto build test ERROR on 0c2bc7e77f8a46125d6da37a048612fe7dd4be24]

url:    https://github.com/intel-lab-lkp/linux/commits/Jasper-Wise/virtio_pci-report-the-length-actually-mapped-for-a-capability/20261217-161911
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261217161924.1174113-10-jaspwise%40amazon.co.uk
patch subject: [PATCH v3 09/14] virtio: add a device memory buffer region allocator
config: um-randconfig-2001-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218124949.LPBpryBK-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218124949.LPBpryBK-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218124949.LPBpryBK-lkp@intel.com/

All errors (new ones prefixed by >>):

   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: drivers/virtio/virtio_dmb.o: in function `virtio_dmb_destroy':
>> drivers/virtio/virtio_dmb.c:523:(.text+0x80): undefined reference to `memunmap'
   /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: drivers/virtio/virtio_dmb.o: in function `virtio_dmb_init':
>> drivers/virtio/virtio_dmb.c:720:(.text+0x339): undefined reference to `memremap'
>> /usr/lib/gcc/i686-linux-gnu/14/../../../../i686-linux-gnu/bin/ld: drivers/virtio/virtio_dmb.c:790:(.text+0x54c): undefined reference to `memunmap'
   clang: error: linker command failed with exit code 1 (use -v to see invocation)


vim +523 drivers/virtio/virtio_dmb.c

   470	
   471	/**
   472	 * virtio_dmb_destroy - release the Device Memory Buffer state of a device
   473	 * @vdev: the device
   474	 *
   475	 * Does nothing unless @vdev is currently using a Device Memory Buffer, and
   476	 * refuses if the device still has virtqueues.  The mapping and the region
   477	 * claim then stay behind until something deletes those virtqueues and calls
   478	 * again, which unbinding the driver does: virtio_dev_remove() calls the
   479	 * driver's remove() before this.
   480	 */
   481	void virtio_dmb_destroy(struct virtio_device *vdev)
   482	{
   483		struct virtio_dmb *dmb;
   484	
   485		/* vdev->map identifies which member of vdev->vmap is live. */
   486		if (vdev->map != &virtio_dmb_map_ops)
   487			return;
   488	
   489		/*
   490		 * A virtqueue keeps the mapping token it was created with, while
   491		 * vdev->map is consulted afresh on every dispatch.  Clearing vdev->map
   492		 * therefore does not disarm a live virtqueue, it redirects that
   493		 * virtqueue's copy of the token into the DMA API, where the pointer
   494		 * this frees would be used as a struct device.  Refuse instead and leak
   495		 * the mapping, which is better than a use-after-free.
   496		 *
   497		 * Reported rather than warned about: a device that fails to report its
   498		 * region on the way back from a suspend takes virtio_device_restore()
   499		 * to its error path, which calls this, and a driver with no freeze
   500		 * callback still has its virtqueues at that point, correctly.  A
   501		 * condition a correct driver can satisfy must not taint the kernel.
   502		 */
   503		if (virtio_dmb_vqs_live(vdev)) {
   504			dev_warn(&vdev->dev,
   505				 "device memory buffer not released, virtqueues are still live\n");
   506			return;
   507		}
   508	
   509		dmb = vdev->vmap.dmb;
   510	
   511		/* Put back exactly what the transport had installed. */
   512		vdev->map = dmb->prev_map;
   513		vdev->vmap = dmb->prev_vmap;
   514	
   515		/*
   516		 * gen_pool_destroy() ends at a BUG_ON() for a pool with an allocation
   517		 * outstanding (lib/genalloc.c:255).  Every allocation belongs to a
   518		 * virtqueue, and the refusal above establishes that none is left, which
   519		 * is also why the records are empty by now.
   520		 */
   521		gen_pool_destroy(dmb->pool);
   522		kvfree(dmb->allocs);
 > 523		memunmap(dmb->map_va);
   524		if (dmb->map_claimed)
   525			release_mem_region(dmb->map_phys, dmb->map_len);
   526		kfree(dmb);
   527	}
   528	EXPORT_SYMBOL_GPL(virtio_dmb_destroy);
   529	
   530	/**
   531	 * virtio_dmb_init - make a device's Device Memory Buffer state current
   532	 * @vdev: the device, with feature negotiation complete
   533	 *
   534	 * Reads the shared memory id the device reports, locates the region, builds an
   535	 * allocator over it and routes every mapping of the device through it.  When
   536	 * the feature is not negotiated, releases any state a previous negotiation
   537	 * left behind.
   538	 *
   539	 * Reached again from resume and from reset completion.  A device that reports
   540	 * the region it reported last time keeps the state it already has, so handles
   541	 * held by a virtqueue that outlived the transition stay valid.
   542	 *
   543	 * A caller that gets an error must set the FAILED device status bit, and must
   544	 * not touch the device for anything else before it does.  The device has
   545	 * already confirmed the feature by the time this runs, so it is entitled to
   546	 * assume the driver will address it through the region; the bit is what tells
   547	 * it the driver gave up instead.
   548	 *
   549	 * Return: 0 on success, or a negative errno.
   550	 */
   551	int virtio_dmb_init(struct virtio_device *vdev)
   552	{
   553		struct virtio_shm_region region;
   554		struct virtio_dmb *dmb;
   555		unsigned int nslots, skew;
   556		u64 base_off, slots = 0;
   557		size_t map_len;
   558		u16 shm_id;
   559		int err;
   560	
   561		if (!virtio_has_feature(vdev, VIRTIO_F_DMB)) {
   562			/*
   563			 * The feature may have been withdrawn across re-negotiation.
   564			 * virtio_dmb_destroy() refuses under live virtqueues, and
   565			 * returning 0 after a refusal would leave these map operations
   566			 * installed for a device that has not negotiated the feature,
   567			 * so every later mapping would resolve a handle against a
   568			 * region the device no longer agrees it has.
   569			 */
   570			virtio_dmb_destroy(vdev);
   571			if (vdev->map == &virtio_dmb_map_ops)
   572				return -EBUSY;
   573			return 0;
   574		}
   575	
   576		/*
   577		 * Without both of these the region cannot be located at all, which is
   578		 * what keeps a transport that does not implement them from offering the
   579		 * feature in the first place.
   580		 */
   581		if (!vdev->config->get_dmb_shm_id || !vdev->config->get_shm_region) {
   582			dev_warn(&vdev->dev,
   583				 "transport cannot locate a device memory buffer\n");
   584			return -EINVAL;
   585		}
   586	
   587		err = vdev->config->get_dmb_shm_id(vdev, &shm_id);
   588		if (err)
   589			return err;
   590	
   591		/* A region is looked up by a u8 id. */
   592		if (shm_id > U8_MAX) {
   593			dev_warn(&vdev->dev,
   594				 "device memory buffer id %u out of range\n", shm_id);
   595			return -EINVAL;
   596		}
   597	
   598		if (!virtio_get_shm_region(vdev, &region, shm_id)) {
   599			dev_warn(&vdev->dev,
   600				 "cannot locate device memory buffer region %u\n",
   601				 shm_id);
   602			return -ENODEV;
   603		}
   604	
   605		/*
   606		 * A device reports a region whose base is aligned to at least the
   607		 * largest alignment any virtqueue layout requires of an area.  The
   608		 * driver holds the pool to PAGE_SIZE, which is stronger, and checks
   609		 * below that memremap() preserved the base's page offset.  Start the
   610		 * pool at a PAGE_SIZE-aligned address and record the skew, so that
   611		 * page-granular allocation makes every absolute address aligned.
   612		 *
   613		 * PAGE_SIZE - skew is the distance to the first aligned address
   614		 * strictly after the region start, so the pool never begins at the
   615		 * region's first byte and no handle is ever 0.  Address 0 is reserved,
   616		 * a device that predates the reservation reads a queue address of 0 as
   617		 * a queue never programmed, and gen_pool_alloc() returns 0 for failure,
   618		 * so the value is unusable three times over.
   619		 */
   620		skew = offset_in_page(region.addr);
   621		base_off = PAGE_SIZE - skew;
   622	
   623		if (region.len > base_off)
   624			slots = (region.len - base_off) >> PAGE_SHIFT;
   625	
   626		/*
   627		 * The least a region could hold: one minimally-sized virtqueue plus one
   628		 * buffer in flight against it.  A packed queue costs three allocations
   629		 * and a split queue up to two when the transport aligns its areas to
   630		 * PAGE_SIZE, so four pages is the floor for either layout.  It is a
   631		 * floor and not a sufficiency check: how much a device needs depends on
   632		 * how many virtqueues its driver creates and how deep they are, neither
   633		 * of which is known before find_vqs().
   634		 *
   635		 * The upper bounds are what a page index, a mapping length and a
   636		 * published handle can each represent.  The length bound is exclusive
   637		 * because the mapping is base_off longer than the pool, and at the last
   638		 * representable page count that sum would wrap on a 32-bit size_t.
   639		 */
   640		if (slots < 4 || slots > UINT_MAX ||
   641		    slots >= (u64)(SIZE_MAX >> PAGE_SHIFT) ||
   642		    base_off + (slots << PAGE_SHIFT) - 1 >
   643				DMA_BIT_MASK(BITS_PER_TYPE(dma_addr_t))) {
   644			dev_warn(&vdev->dev,
   645				 "device memory buffer region holds %llu usable pages\n",
   646				 slots);
   647			return -EINVAL;
   648		}
   649		nslots = slots;
   650	
   651		/* Nothing outside the pool and the bytes ahead of it is used. */
   652		map_len = base_off + ((size_t)nslots << PAGE_SHIFT);
   653	
   654		/*
   655		 * The transport reports the region in 64 bits while a resource is
   656		 * addressed in resource_size_t.  Refuse a region that does not fit
   657		 * rather than claim and map a truncated one.
   658		 */
   659		if (region.addr > (u64)(resource_size_t)-1 - map_len) {
   660			dev_warn(&vdev->dev,
   661				 "device memory buffer region at 0x%llx is not addressable\n",
   662				 region.addr);
   663			return -EINVAL;
   664		}
   665	
   666		/*
   667		 * Everything that identifies the region is known now and nothing has
   668		 * been touched, so an unchanged region is adopted instead of being torn
   669		 * down and rebuilt identically.  That is what lets a virtqueue which
   670		 * outlived a suspend or a reset keep handles that are still valid.  A
   671		 * region that moved can be neither adopted nor replaced under live
   672		 * virtqueues, so refuse without a warning: a device that moves its
   673		 * region while its driver still has virtqueues is misbehaving, which is
   674		 * not evidence of a kernel bug.
   675		 */
   676		if (vdev->map == &virtio_dmb_map_ops) {
   677			dmb = vdev->vmap.dmb;
   678	
   679			if (dmb->shm_id == shm_id && dmb->map_phys == region.addr &&
   680			    dmb->map_len == map_len)
   681				return 0;
   682	
   683			if (virtio_dmb_vqs_live(vdev))
   684				return -EBUSY;
   685	
   686			virtio_dmb_destroy(vdev);
   687		}
   688	
   689		dmb = kzalloc(sizeof(*dmb), GFP_KERNEL);
   690		if (!dmb)
   691			return -ENOMEM;
   692	
   693		dmb->vdev = vdev;
   694		dmb->shm_id = shm_id;
   695		dmb->base_off = base_off;
   696		dmb->map_phys = region.addr;
   697		dmb->map_len = map_len;
   698		dmb->nslots = nslots;
   699	
   700		/*
   701		 * A shared memory region need not lie in a BAR the transport already
   702		 * claimed, so record a claim on the range here.  The claim is advisory:
   703		 * where the region does lie in such a BAR the transport's own claim
   704		 * covers it already, which is not a conflict, so it must not fail the
   705		 * device.
   706		 */
   707		dmb->map_claimed = request_mem_region(region.addr, map_len,
   708						      "virtio-dmb") != NULL;
   709		if (!dmb->map_claimed)
   710			dev_dbg(&vdev->dev,
   711				"device memory buffer region at 0x%llx already reserved\n",
   712				region.addr);
   713	
   714		/*
   715		 * MEMREMAP_WB - All transports require VIRTIO_DMB_MEM_TYPE_COHERENT
   716		 * which indicates that the DMB SHM region is cache coherent.
   717		 * MEMREMAP_DEC - The DMB region is shared memory to a hypervisor so
   718		 * that both sides can see it.
   719		 */
 > 720		dmb->map_va = memremap(region.addr, map_len,
   721				       MEMREMAP_WB | MEMREMAP_DEC);
   722		if (!dmb->map_va) {
   723			/* memremap() is silent, and every sibling failure names itself. */
   724			dev_warn(&vdev->dev,
   725				 "cannot map device memory buffer region at 0x%llx\n",
   726				 region.addr);
   727			err = -ENOMEM;
   728			goto err_unclaim;
   729		}
   730	
   731		/*
   732		 * The skew was derived from the physical base, so the pool is aligned
   733		 * in the mapping only if the mapping kept that page offset.
   734		 */
   735		if (offset_in_page(dmb->map_va) != skew) {
   736			dev_warn(&vdev->dev,
   737				 "device memory buffer mapping is not page aligned\n");
   738			err = -EINVAL;
   739			goto err_unmap;
   740		}
   741		dmb->base_va = dmb->map_va + base_off;
   742	
   743		/*
   744		 * One record per pool page, allocated up front so that claiming an
   745		 * allocation never has to allocate one.  kvcalloc() because the array
   746		 * grows with the region and a large one has no need to be physically
   747		 * contiguous.
   748		 */
   749		dmb->allocs = kvcalloc(dmb->nslots, sizeof(*dmb->allocs), GFP_KERNEL);
   750		if (!dmb->allocs) {
   751			err = -ENOMEM;
   752			goto err_unmap;
   753		}
   754	
   755		/*
   756		 * PAGE_SHIFT as the minimum allocation order, so that every handle is
   757		 * page-aligned and one page is the granule a record accounts in.  The
   758		 * pool is addressed by kernel address and carries the address within
   759		 * the region as its physical base, so gen_pool_virt_to_phys() yields
   760		 * the address the driver publishes to the device.
   761		 */
   762		dmb->pool = gen_pool_create(PAGE_SHIFT, -1);
   763		if (!dmb->pool) {
   764			err = -ENOMEM;
   765			goto err_free_allocs;
   766		}
   767	
   768		err = gen_pool_add_virt(dmb->pool, (unsigned long)dmb->base_va,
   769					base_off, virtio_dmb_pool_size(dmb), -1);
   770		if (err)
   771			goto err_destroy_pool;
   772	
   773		dmb->prev_map = vdev->map;
   774		dmb->prev_vmap = vdev->vmap;
   775	
   776		vdev->vmap.dmb = dmb;
   777		vdev->map = &virtio_dmb_map_ops;
   778	
   779		dev_info(&vdev->dev,
   780			 "device memory buffer %u at 0x%016llx, %u usable pages\n",
   781			 shm_id, region.addr, nslots);
   782	
   783		return 0;
   784	
   785	err_destroy_pool:
   786		gen_pool_destroy(dmb->pool);
   787	err_free_allocs:
   788		kvfree(dmb->allocs);
   789	err_unmap:
   790		memunmap(dmb->map_va);
   791	err_unclaim:
   792		if (dmb->map_claimed)
   793			release_mem_region(region.addr, map_len);
   794		kfree(dmb);
   795	
   796		return err;
   797	}
   798	EXPORT_SYMBOL_GPL(virtio_dmb_init);
   799	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
