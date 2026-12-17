Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502782;
	b=Hv+3nSJEBk3ZT1oLDjCQNIbxekc/e6CCibMbSSNyNdrMqWLSDdtK6oyn0dC/tqxMdWs7
	 vMM1c/YDxtIvJjTDkkKb4xphVNbk8yAmCJNYbCkzRd3S8rJzhpk42+j8WpwcPdMVgEXdY
	 Gw+ykj2j6qJ8Ajzu5mi7E+TNX4QXPoDldpU5WkGHQBd/P/qgQTMEpjFD1pouIbn9TZcu2
	 ORZxsXTW7xgamhWAEp80RJf8coAOlaQ9d5wR+qf0Yc5HZGRSKHv65dwnUxQ4ZLsyQPuvX
	 eQn+TGwvOOQtLhMrwicrqzQl7+vPo4Lng93snwIHVEa4iv3TwKkkSjvselgGyyhSxpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LG67CPoJL16m4m0LGZ4oSD60P7V9v9eqQYf0IZPTN+s=;
	b=MMkEbaBXmwN12x2IryZSSTBXAcqS1YXCEn5BD//OXZb9OnqEMed6S8QdbXPKnKCqOArY
	 4ELvtZl498IRoyq+NZayGwx8ChX36v/g9gf4ssdXsKgvspheZYbC0ipDY7V3aCfwDK2cO
	 aHdm0GZErW2pHeI2hSeY7+E0pNl8mloLFW0eK+QA2hBZ8dlETnnq+1QsKXbWFDwCXr+aU
	 1V6BV1ZPvLYI1UwLsAAcqi5lt6VwLHwCLj1j1zo3OYWloedpoFUigZQMTmG9xpVHbiRxv
	 jNwDVgvbMB69ByjclHP7OZ421t5aE4JciclkmU22jlh8MYiHhySqzvRVlqmuF0c2ndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmJzPVWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691DA606A32F;
	Thu, 17 Dec 2026 10:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmJzPVWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C8A1F00936;
	Thu, 17 Dec 2026 10:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502782;
	bh=LG67CPoJL16m4m0LGZ4oSD60P7V9v9eqQYf0IZPTN+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lmJzPVWRXnUo0gETSE0pBr1AsGjRIv9uOSh6UVyHsgKQc1riqPQUDl7WIXb9NpmZR
	 xTDkGNNGfIlHXiamDnyKWy/KrmJjvaGPpjdd4BeeVgMY1ptCJygCa0H7RG4CuWcjx+
	 8khuJX9RvbnNyIzMFejU8iDgGYJwlrcvu7XpKgf24DuyNtkpiKxPt4hnk7A1A99NYF
	 sXylGGptLBbh/gyxHmqWM5aoj4wZSy4PfnZgBDg/v6+iQBby/21gLLdE/ETu7bXmoc
	 hZ7pN1vX0C+3zFJUTtGtrscg4Iv9BLdeRvJTB54aALaTWtBUVOnLE1rJ7beW3OHSOx
	 vHoP2qMy0b3eA==
Message-ID: <sashiko-outbox-274975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/40] nitro_enclaves: Expose CPU pool state under
 sysfs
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
In-Reply-To: <90aa834f0e569140aac257883ffb60226c27b98a.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <90aa834f0e569140aac257883ffb60226c27b98a.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:40 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] nitro_enclaves: ne_cpu_pool_sysfs_init() omits hotplugged
  NUMA nodes
- [Medium] nitro_enclaves: total_read()/used_read() hold pool mutex
  across kasprintf()
- [Medium] nitro_enclaves: releasing ne_devs.lock before sysfs init in
  ne_pci_probe()
- [Low] nitro_enclaves: ABI doc falsely claims reads wait on ne_cpus
  writes
- [Low] nitro_enclaves: ABI doc misstates cpu_pool state after
  misc_register()
--

commit 908105bded535b2a7bc76dbcbab23213836a2829
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Expose CPU pool state under sysfs

This commit adds read-only binary sysfs attributes under
/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/ to report total,
used, and available CPU pool threads both pool-wide and per NUMA node.

> diff --git a/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_e=
nclaves b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclav=
es
> new file mode 100644
> index 0000000000000..596054b75e0cf
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
> @@ -0,0 +1,75 @@

[ ... ]

> +		A read takes the pool lock, so it can wait for a write to
> +		ne_cpus to finish.

[Severity: Low]
Does a sysfs read actually wait for a write to ne_cpus to finish?

ne_replace_cpu_pool() calls ne_detach_cpu_pool(), which clears total_cpus
and used_cpus, sets node_cpus to NULL, and drops ne_cpu_pool.mutex before
onlining the old CPUs and offlining the new ones in ne_setup_cpu_pool().
A concurrent sysfs read acquires ne_cpu_pool.mutex right away and sees an
empty pool throughout the CPU hotplug transition rather than waiting.

[ ... ]

> +		The directories appear once the device has been probed and the
> +		misc device registered, so a reader that opens the misc device
> +		the moment it appears can find cpu_pool empty.

[Severity: Low]
Will a reader that accesses sysfs right after the misc device appears see
cpu_pool empty, or can it hit ENOENT or a partial directory tree?

ne_pci_probe() calls misc_register() before ne_cpu_pool_sysfs_init()
creates the cpu_pool kobject and its nodeX subdirectories.  Until that
finishes, cpu_pool may not exist yet or may only have some of its files
and nodeX directories.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 8c3e8d0354e51..7ab89f36dd024 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> +static ssize_t total_read(struct file *file, struct kobject *kobj,
> +			  const struct bin_attribute *attr, char *buf,
> +			  loff_t off, size_t count)
> +{
> +	ssize_t n;
> +
> +	mutex_lock(&ne_cpu_pool.mutex);
> +	n =3D cpumap_print_list_to_buf(buf, &ne_cpu_pool.total_cpus, off, count=
);
> +	mutex_unlock(&ne_cpu_pool.mutex);
> +
> +	return n;
> +}
> +
> +static const BIN_ATTR_RO(total, CPULIST_FILE_MAX_BYTES);
> +
> +static ssize_t used_read(struct file *file, struct kobject *kobj,
> +			 const struct bin_attribute *attr, char *buf,
> +			 loff_t off, size_t count)
> +{
> +	ssize_t n;
> +
> +	mutex_lock(&ne_cpu_pool.mutex);
> +	n =3D cpumap_print_list_to_buf(buf, &ne_cpu_pool.used_cpus, off, count);
> +	mutex_unlock(&ne_cpu_pool.mutex);
> +
> +	return n;
> +}

[Severity: Medium]
Can total_read() and used_read() avoid holding ne_cpu_pool.mutex across
cpumap_print_list_to_buf()?

cpumap_print_list_to_buf() calls bitmap_print_to_buf(), which runs
kasprintf(GFP_KERNEL, ...) and formats the full cpulist.  Since these
files are world-readable (0444), polling them under memory pressure can
stall enclave creation, vCPU allocation, and teardown on
ne_cpu_pool.mutex.

Snapshotting the mask into a temporary cpumask_var_t under the mutex and
formatting after unlocking, as avail_read() and ne_cpu_pool_node_read()
already do, avoids holding the mutex across allocation and formatting.

[ ... ]

> + * A directory is made for each node that is online now. A node that com=
es
> + * online later has no directory, and the pool cannot take a thread of it
> + * either: ne_setup_cpu_pool() refuses a CPU that is offline.

[ ... ]

> +	for_each_online_node(nid) {
> +		char name[16];
> +
> +		snprintf(name, sizeof(name), "node%u", nid);

[Severity: Medium]
Does iterating for_each_online_node() here miss NUMA nodes that come
online after ne_pci_probe()?

ne_setup_cpu_pool() checks cpu_is_offline() when ne_cpus is written, not
at probe time.  If a possible NUMA node is offline during probe and a CPU
on it is brought online later, cpu_up() calls try_online_node(),
ne_setup_cpu_pool() accepts its CPUs into total_cpus and node_cpus[], and
NE_ADD_ANY_VCPU accepts the node because it checks N_POSSIBLE.

Without a cpu_pool/nodeX directory for that node, orchestrators cannot
query its capacity and the nodeX/total files no longer partition
cpu_pool/total as documented.  Iterating for_each_node() instead (matching
the nr_node_ids array sizing and NE_ADD_ANY_VCPU) or handling node hotplug
would keep them in sync.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 2ccc1bb1bf40e..e494e426972d3 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
> @@ -699,8 +699,20 @@ static int ne_pci_probe(struct pci_dev *pdev, const =
struct pci_device_id *id)
> =20
>  	up_write(&ne_devs.lock);
> =20
> +	rc =3D ne_cpu_pool_sysfs_init();
> +	if (rc < 0) {
> +		dev_err(&pdev->dev, "Error in cpu pool sysfs init [rc=3D%d]\n",
> +			rc);
> +
> +		goto deregister_misc_dev;
> +	}
> +
>  	return 0;
> =20
> +deregister_misc_dev:
> +	down_write(&ne_devs.lock);
> +	ne_pci_dev_detach_enclaves(ne_pci_dev);
> +	misc_deregister(ne_devs.ne_misc_dev);
>  disable_ne_pci_dev:
>  	ne_devs.ne_pci_dev =3D NULL;
>  unlock_ne_devs:

[Severity: Medium]
Can releasing ne_devs.lock before ne_cpu_pool_sysfs_init() leak enclaves
if sysfs initialization fails?

CPU0 (ne_pci_probe)               CPU1 (userspace)
misc_register(ne_misc_dev)
up_write(&ne_devs.lock)
                                  open("/dev/nitro_enclaves")
                                  ioctl(NE_CREATE_VM) -> enclave created
ne_cpu_pool_sysfs_init() fails
down_write(&ne_devs.lock)
ne_pci_dev_detach_enclaves()
  ne_enclave->detached =3D true
misc_deregister(ne_misc_dev)
up_write(&ne_devs.lock)
                                  close(enclave_fd)
                                    ne_enclave_release()
                                      if (ne_enclave->detached)
                                        return -ENODEV  <-- leaks enclave

Because ne_enclave_release() skips ne_enclave_free() when detached is set,
any enclave created in that window leaks its struct ne_enclave, pinned
user pages, and dedicated CPU pool cores.

Keeping ne_devs.lock held across ne_cpu_pool_sysfs_init() prevents
NE_CREATE_VM from running before probe completes and avoids detaching
enclaves on the error path; none of the cpu_pool sysfs callbacks acquire
ne_devs.lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D3
