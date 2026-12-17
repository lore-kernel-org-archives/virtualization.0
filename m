Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502818;
	b=D9+uYK4+qzx2W82ecXWwb6Ggy0OBfrE6pEAFriSuihAGIp/2qGbu6ew4NpTmNCNRoKtc
	 dbHoppLK078WRwoGBOoxGD0pragkUTCJbv3RMUIM2awAZD04JHAmhNAkFjWBDrEXWhmiT
	 Saj021PXz30OldhOdp6Ygmqeom7g1pRRCZ88RXR9sjh09M6DPC85R26hNVWQZB4xX4bCP
	 IlXotCAiMIrD+3TEcWJxyrDDdb5at4EEydXZv8BiZtOGNZfqwgNqMQQTyJ2YG8tYm26Yy
	 LLWGM4DRnaRTr8mNtbLxbkmxEa0eBctyWBcfpgiAUyomQ2oFO+udVyCG/b86extZalw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502818;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vj223EjfRLb96uiJdNgKoa8+IoHMb1u8zc02jhbh/2c=;
	b=v5S7Zp81OAjjounzmlPQfm1ZmvbNmV+EIWMwT21zpl2w+1dnYkzL97xjYhaZowbcLE1q
	 49cV99LwgldUFO4OMnPq/AzV8G03iUATrlY7amAS1Q0jW2CiBwWejwCZ3jTw9d+/IaDRv
	 kVbwlZMzCbU4wI/Wv2zqf/i63Qd59fmigAuQjV9jpzbqlIoukwGwn0VYIHfhF9eFkOU29
	 pvuz3Zfx2Md+AvNDjbbcf0y/Rg0xdBNSIcXg5miuwa8xuT0DX1EIdYHEdLYpuWkWnCNtO
	 RoBbXi5+aSXW+dxIBAfHTJZl4kurtfgklWo3guydfqjYvKF82LEvlx13sBD7AVsUIaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q6j7i/Qp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33202606A331;
	Thu, 17 Dec 2026 10:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6j7i/Qp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04DCC1F00936;
	Thu, 17 Dec 2026 10:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502818;
	bh=Vj223EjfRLb96uiJdNgKoa8+IoHMb1u8zc02jhbh/2c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q6j7i/QpuPRJ1JpDADQNjm52JZulH9NxmsCxNzohrF6r/Vfj18epJ/GQH/4it9wHN
	 fg+DI6Wubc4fAPx5APn2+FZUqoP8406l6uBoELxtFfcZWqJeD7MQWz4QvMugJCyVoK
	 FjkPJHB+Kd07dD/alQ3iAJ/jp5hFRSz+vQ7CngaPZB0Kp6D/zDn/qDOjyqaFWwDkO8
	 YJ2yDxr1UiGR2AxRs5QqpW0M4jaJ3EsN2YRCTHS9woHSABfGX++2gJ0Z3DwlU7iGvk
	 lCUkECurxJDM+G+jWhnRsUeKIz4loGoIhhH5wbSwXIEJZ2ANMRWfLZ3/yrCKoUQcwm
	 NHxfGRMZWDzAg==
Message-ID: <sashiko-outbox-275009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 37/40] nitro_enclaves: Add
 NE_ENCLAVE_CPU_OVERCOMMIT_MODE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <4c23890bf614cdc762281af3a6fc6047da54e8a6.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <4c23890bf614cdc762281af3a6fc6047da54e8a6.1797067768.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:16 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] nitro_enclaves: overcommit enclaves increment nr_enclaves,
  blocking ne_cpus
- [Medium] nitro_enclaves: unlocked topology/NUMA reads in
  ne_get_floating_vcpu_id()
- [Medium] nitro_enclaves: overcommit enclave creation races with
  ne_replace_cpu_pool()
- [Low] nitro_enclaves: non-possible CPUs picked before possible ones in
  ne_get_floating_vcpu_id()
- [Low] nitro_enclaves: quadratic pool scan under global mutex in
  ne_get_floating_vcpu_id()
- [Low] nitro_enclaves: unused threads_per_core allocations for
  overcommit enclaves
--

commit 29b4875896253ac8f02ded6417e464d227eae36d
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_ENCLAVE_CPU_OVERCOMMIT_MODE

This commit adds the NE_ENCLAVE_CPU_OVERCOMMIT_MODE launch flag so an
enclave slot can have its vCPUs scheduled by the host alongside the
parent VM's CPUs without taking dedicated cores from the NE CPU pool.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index c54a3aa1fd3be..b720f00971bf3 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -1286,6 +1327,118 @@ static bool ne_donated_cpu(struct ne_enclave *ne_=
enclave, unsigned int cpu)
>  	return false;
>  }
> =20
> +static int ne_cpu_pool_core(unsigned int cpu)
> +{
> +	unsigned int i =3D 0;
> +
> +	if (!cpumask_test_cpu(cpu, &ne_cpu_pool.total_cpus))
> +		return -1;
> +
> +	for (i =3D 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
> +		if (cpumask_test_cpu(cpu, ne_cpu_pool.core_cpus[i]))
> +			return i;
> +
> +	return -1;
> +}

[ ... ]

> +static int ne_get_floating_vcpu_id(struct ne_enclave *ne_enclave, u32 *v=
cpu_id,
> +				   unsigned int lowest_id, int nid)
> +{
> +	const struct cpumask *siblings;
> +	unsigned int first =3D nr_cpu_ids;
> +	unsigned int cpu;
> +	int core;
> +
> +	mutex_lock(&ne_cpu_pool.mutex);
> +
> +	for (cpu =3D lowest_id; cpu < nr_cpu_ids; cpu++) {
> +		if (cpumask_test_cpu(cpu, ne_enclave->vcpu_ids))
> +			continue;
> +
> +		if (!cpu_possible(cpu)) {
> +			if (nid !=3D NUMA_NO_NODE)
> +				continue;
> +
> +			if (first =3D=3D nr_cpu_ids)
> +				first =3D cpu;
> +
> +			continue;
> +		}

[Severity: Low]
Can this pick a non-possible CPU id ahead of free possible CPUs?

On a host with a hole in cpu_possible_mask below nr_cpu_ids, NE_ADD_VCPU
with vcpu_id =3D=3D 0 records the non-possible id in first and returns it
whenever no SMT sibling matches.

If the hypervisor rejects a non-existent parent CPU id in SLOT_ADD_VCPU,
ne_enclave->vcpu_ids is never updated and subsequent NE_ADD_VCPU(0) calls
keep failing on the same id.  Keeping non-possible ids in a separate
last-resort fallback (or skipping them) would avoid this.

> +		core =3D ne_cpu_pool_core(cpu);
> +		if (core >=3D 0)
> +			siblings =3D ne_cpu_pool.core_cpus[core];
> +		else
> +			siblings =3D topology_sibling_cpumask(cpu);
> +
> +		if (nid !=3D NUMA_NO_NODE &&
> +		    (core >=3D 0 ? ne_cpu_pool.core_nid[core] : cpu_to_node(cpu)) !=3D=
 nid)
> +			continue;
> +
> +		if (first =3D=3D nr_cpu_ids)
> +			first =3D cpu;
> +
> +		if (cpumask_intersects(ne_enclave->vcpu_ids, siblings))
> +			break;
> +	}

[Severity: Medium]
Does reading topology_sibling_cpumask() and cpu_to_node() without
cpus_read_lock() race with CPU hotplug?

CPU0                              CPU1
ne_get_floating_vcpu_id()         cpu_down()
  mutex_lock(&ne_cpu_pool.mutex)    cpus_write_lock()
  ...                               ...
                                    remove_siblinginfo()
                                      cpumask_clear(
                                        topology_sibling_cpumask(cpu))
  cpumask_intersects(...,
    siblings)  <-- data race

CPU hot-unplug mutates topology_sibling_cpumask(cpu) with plain stores
under cpu_hotplug_lock (remove_siblinginfo() on x86, clear_cpu_topology()
on arm64), while ne_get_floating_vcpu_id() reads it with plain bitmap
loads and may read cpu_to_node() on a CPU going offline.

This can trigger a KCSAN data race or yield mispaired SMT siblings and
wrong NUMA placement.  Acquiring cpus_read_lock(), as ne_setup_cpu_pool()
does, would serialize against hotplug.

> +	mutex_unlock(&ne_cpu_pool.mutex);

[Severity: Low]
Is this O(nr_cpu_ids * nr_parent_vm_cores) scan under ne_cpu_pool.mutex
avoidable?

Whenever ne_enclave->vcpu_ids is empty or has no free SMT sibling left
(every odd vCPU on 2-way SMT x86 and every vCPU on non-SMT arm64), the
loop scans all the way to nr_cpu_ids and calls ne_cpu_pool_core() for
every free pool CPU while holding the global ne_cpu_pool.mutex.

On large hosts this holds the global pool mutex unnecessarily against
concurrent enclave and sysfs operations.  Checking siblings only for CPUs
already in ne_enclave->vcpu_ids or indexing cores by CPU avoids the
quadratic scan.

[ ... ]

> @@ -3581,22 +3787,31 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *=
ne_pci_dev, u64 flags,
>  		slot_alloc_req.flags =3D flags;
>  	}
> =20
> -	mutex_lock(&ne_cpu_pool.mutex);
> +	/*
> +	 * The pool hands out the cores a slot runs its vCPUs on, and it has
> +	 * none left once every core in it has had its threads taken, which is
> +	 * also where a parent that never set one up starts. A slot the host
> +	 * schedules the vCPUs of takes no core out of the pool, so what the
> +	 * pool has left says nothing about it.
> +	 */
> +	if (!(flags & NE_ENCLAVE_CPU_OVERCOMMIT_MODE)) {
> +		mutex_lock(&ne_cpu_pool.mutex);
> =20
> -	for (i =3D 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
> -		if (!cpumask_empty(ne_cpu_pool.avail_threads_per_core[i]))
> -			break;
> +		for (i =3D 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
> +			if (!cpumask_empty(ne_cpu_pool.avail_threads_per_core[i]))
> +				break;
> =20
> -	if (i =3D=3D ne_cpu_pool.nr_parent_vm_cores) {
> -		dev_err_ratelimited(ne_misc_dev.this_device,
> -				    "No CPUs available in CPU pool\n");
> +		if (i =3D=3D ne_cpu_pool.nr_parent_vm_cores) {
> +			dev_err_ratelimited(ne_misc_dev.this_device,
> +					    "No CPUs available in CPU pool\n");
> =20
> -		mutex_unlock(&ne_cpu_pool.mutex);
> +			mutex_unlock(&ne_cpu_pool.mutex);
> =20
> -		return -NE_ERR_NO_CPUS_AVAIL_IN_POOL;
> -	}
> +			return -NE_ERR_NO_CPUS_AVAIL_IN_POOL;
> +		}
> =20
> -	mutex_unlock(&ne_cpu_pool.mutex);
> +		mutex_unlock(&ne_cpu_pool.mutex);
> +	}

[Severity: Medium]
Can an overcommit enclave now be created and add vCPUs in the unlocked
window of ne_replace_cpu_pool()?

CPU0                              CPU1
ne_replace_cpu_pool()
  ne_detach_cpu_pool()
  unlock(enclaves_list_mutex)
  up_read(&ne_devs.lock)
  ne_online_core_slots()
                                  ne_create_vm_ioctl(OVERCOMMIT)
                                  ne_get_floating_vcpu_id()
                                    ne_cpu_pool_core(cpu) =3D=3D -1
                                    topology_sibling_cpumask(cpu)
                                      <-- CPU still offline, mask cleared
  ne_setup_cpu_pool()
    remove_cpu(cpu)
    publish ne_cpu_pool

Before this patch, detaching the pool blocked concurrent enclave creation
because ne_create_vm_ioctl() rejected nr_parent_vm_cores =3D=3D 0.  With th=
at
check bypassed for NE_ENCLAVE_CPU_OVERCOMMIT_MODE, a new enclave can run
ne_get_floating_vcpu_id() while pool CPUs are offline but not yet in
ne_cpu_pool.total_cpus.

In that gap ne_cpu_pool_core() returns -1 and the lookup falls back to
cleared topology_sibling_cpumask() and offline cpu_to_node(), defeating
the core_cpus/core_nid snapshot.  Even with cpus_read_lock(), each
add_cpu()/remove_cpu() drops cpu_hotplug_lock between CPUs, leaving the
gap open.

> @@ -3607,7 +3822,17 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *n=
e_pci_dev, u64 flags,
>  	mutex_lock(&ne_cpu_pool.mutex);
> =20
>  	ne_enclave->nr_parent_vm_cores =3D ne_cpu_pool.nr_parent_vm_cores;
> -	ne_enclave->numa_node =3D ne_cpu_pool.numa_node;
> +
> +	/*
> +	 * The node an enclave takes its memory from is the node its cores
> +	 * are on. A slot the host schedules the vCPUs of holds no core, so
> +	 * it has no node of its own and its memory can come from any of
> +	 * them.
> +	 */
> +	if (flags & NE_ENCLAVE_CPU_OVERCOMMIT_MODE)
> +		ne_enclave->numa_node =3D NUMA_NO_NODE;
> +	else
> +		ne_enclave->numa_node =3D ne_cpu_pool.numa_node;
> =20
>  	mutex_unlock(&ne_cpu_pool.mutex);

[Severity: Low]
Does an overcommit enclave need to snapshot nr_parent_vm_cores and
allocate threads_per_core[]?

Because NE_ENCLAVE_CPU_OVERCOMMIT_MODE never consults the CPU pool,
ne_enclave->threads_per_core stays empty.  On a host with a CPU pool
configured, ne_create_vm_ioctl() still allocates nr_parent_vm_cores
cpumasks under enclaves_list_mutex.

ne_start_enclave_ioctl() then scans those empty masks, and
ne_enclave_remove_all_vcpu_id_entries() frees them while holding both
global mutexes.  Leaving nr_parent_vm_cores at 0 and threads_per_core at
NULL for overcommit enclaves avoids this overhead.

[Severity: Medium]
Should ne_create_vm_ioctl() skip incrementing ne_cpu_pool.nr_enclaves for
overcommit enclaves?

Later in ne_create_vm_ioctl(), the pool enclave counter is still
incremented unconditionally:

drivers/virt/nitro_enclaves/ne_misc_dev.c:ne_create_vm_ioctl() {
    ...
	mutex_lock(&ne_cpu_pool.mutex);
	ne_cpu_pool.nr_enclaves++;
	mutex_unlock(&ne_cpu_pool.mutex);
    ...
}

Because ne_replace_cpu_pool() fails with -EPERM whenever nr_enclaves is
non-zero, running an overcommit enclave blocks setting, resizing, or
clearing ne_cpus even though it holds no pool cores.  If
ne_enclave_free_slot() fails on release, nr_enclaves stays stuck non-zero.

Skipping both the increment in ne_create_vm_ioctl() and the matching
decrement in ne_enclave_remove_all_vcpu_id_entries() for
NE_ENCLAVE_CPU_OVERCOMMIT_MODE enclaves would keep ne_cpus usable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D37
