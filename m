Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161292;
	b=rL/k9oEh0CWRU1GIKPxVePiROoXR8h+eSxlMdofH0rFbpVAoOPMYeuijPJ8crvX25uXS
	 kpZoixB9ZqXkLl3r/PGoC3Fz6qho7mDti9N8AD+mUFubLbxmewGviFtzLfGbaJFTzlinE
	 bgb3fkTkAsobDExgyZadW1cKbQiEUlczc603ZXO2jllHtwyytGidAI1Ch/jQR4ZrIBCyY
	 8V9opLYiKOpkYOHo1G1zG2oVvAWENtgXtTq4h46kIjQ1hB+s84cIXJTqlh5tVp+ddvD9+
	 Hn6UkDye0mI1RDAIdxMkuhJpPEqEFarQdiJsIyRbcKaziYZSbkqwmwW+lAp35tSd+WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5Evc/Ty4TnYOdo68ysrR9Hzl+OkpyJuDz1sUqGwfPuQ=;
	b=jWviBWKnVQirHgvGWPt5ujspd4BuBGAfPzfQJbj0kCrWqoeTq7G3SZ5QN54TVmJoPedv
	 Ai6+t7zBJ+VBmMtJMQnAvkXUyN2Q5h3KLxYr83XW9xdNaWX0eQivZC1qFAMWF5h3C+OPW
	 nSZVuxGw235pzw1IZbUhZ3Kew8oJp5ot+g61bAvLQSc386L0OI5mEJZHQClwI7axCjumK
	 0mcK1iW0gQByKehissM3xBtNdHqe/orLao2UsawnMBDNzB05XoBMcHIedLsL66DnubIn6
	 8CvYMrD8BWpSy70hucmjR1RdXTUfClR0yRPAoDPupEPBFW1zhJm+QLmbmVJZNQE9N/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUvMHvzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAC5606A33A;
	Sun, 13 Dec 2026 11:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUvMHvzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03621F01563;
	Sun, 13 Dec 2026 11:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161291;
	bh=5Evc/Ty4TnYOdo68ysrR9Hzl+OkpyJuDz1sUqGwfPuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YUvMHvzwOCrcaH/CTWB38Gi8CAS8nuIU3rKekWs0QVXr+WZuhukO8b7hFBYMA6eAv
	 53EqZGAIS1xN+vYSltLMmGRlQ66ZDr6pgFBygiXerKuiBNTxmUoHVd4hqdp4ktTzsi
	 N3TfH5kHeMd6rhtRF+iC6skRjv3AfMJAF6OwkD2ItfPEgjS4blT1KKwTEb0y8NesS0
	 +2KLvb2Qpzo5nUDAvASascCxSMvKwFGOkqHxEE5AFdgLSO6SUCCjPrem7ib094ANfz
	 HhzzTiO4OEK6O/CX0sVjUiPKTRWzLEXVxa2yiKtHONFzoTvPTfONIoOUEAKlrfG/9l
	 o0e460wXh8Hcg==
Message-ID: <sashiko-outbox-266675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/23] nitro_enclaves: Stop sending commands to a
 broken device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <101cacf874915c6eeaa87b10bbfc8e8d17a285f4.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <101cacf874915c6eeaa87b10bbfc8e8d17a285f4.1797067714.git.graf@amazon.com>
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
Date: Sun, 13 Dec 2026 11:28:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nitro_enclaves: ne_do_request() -EAGAIN retries ignore
  SIGKILL
- [Medium] nitro_enclaves: ne_mutex_lock_idle() on pci_dev_mutex can
  starve release
- [Low] nitro_enclaves: commit message omits device failure-latching
  cases
--

commit d7d6c81bf0be5ca50b929f823715e3d4c61f1a47
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Stop sending commands to a broken device

This commit adds a 10-minute reply timeout for ENCLAVE_STOP and SLOT_FREE
commands, switches reply waits to TASK_IDLE and pci_dev_mutex waits to
idle/killable modes, and marks the PCI device failed after a timeout or
slot-free failure so no further commands are sent.

> If a STOP/FREE command failed to respond in time (10 minutes), the
> device is clearly broken. Switch to a mode then where it no longer
> accepts any new commands.

[Severity: Low]
Does this paragraph understate when ne_pci_dev->failed is set?

In ne_do_request(), ne_pci_dev->failed is also latched to true when any
other command hits the 120-second reply timeout, or when ENCLAVE_STOP or
SLOT_FREE gets a negative error reply or exhausts its -EAGAIN deadline.

Because that permanently returns -ENODEV for all subsequent commands on
the device, those cases should be described here too.

[ ... ]

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 199c3c7f8c42e..af70c9140dfe6 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -179,9 +184,23 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_=
dev_cmd_type cmd_type,
>  retry:
>  	/*
>  	 * Use this mutex so that the PCI device handles one command request at
> -	 * a time.
> +	 * a time. A slot being freed can hold it for minutes, so let a task
> +	 * that waits for it be killed, unless the task frees a slot itself:
> +	 * release has to do that for a process that is being killed too.
>  	 */
> -	mutex_lock(&ne_pci_dev->pci_dev_mutex);
> +	if (ne_cmd_frees_slot(cmd_type)) {
> +		ne_mutex_lock_idle(&ne_pci_dev->pci_dev_mutex);

[Severity: Medium]
Can ne_mutex_lock_idle() on pci_dev_mutex starve ne_enclave_release()?

ne_mutex_lock_idle() polls mutex_trylock() every 10 ms without joining
the mutex wait list or participating in MUTEX_FLAG_HANDOFF.  Concurrent
ne_set_user_memory_region_ioctl() calls submit back-to-back SLOT_ADD_MEM
commands via mutex_lock_killable() without holding enclaves_list_mutex.

Direct handoffs between those queued waiters can starve
ne_enclave_release() while it holds enclaves_list_mutex.  If a retrying
ENCLAVE_STOP or SLOT_FREE is starved past NE_FREE_TIMEOUT_MSECS,
ne_do_request() returns -EAGAIN and permanently sets ne_pci_dev->failed.

The 10 ms poll also causes 100 Hz wakeups during stalled commands and a
10 ms latency floor on brief contention.  Serializing commands with a
busy flag and wait queue (wait_event_idle() for slot-free commands and
wait_event_killable() for others) would avoid both starvation and polling.

> +	} else {
> +		rc =3D mutex_lock_killable(&ne_pci_dev->pci_dev_mutex);
> +		if (rc)
> +			return rc;
> +	}

[Severity: Medium]
Does the -EAGAIN retry loop still ignore SIGKILL for non-free commands?

On a -EAGAIN reply, ne_do_request() unlocks pci_dev_mutex, sleeps via
msleep() in TASK_UNINTERRUPTIBLE, and jumps back to retry:.  If
pci_dev_mutex is uncontended, mutex_lock_killable() returns 0 via
__mutex_trylock_fast() without checking fatal_signal_pending(current).

A killed task then keeps submitting retries for up to 40 seconds, and a
command submitted after SIGKILL can block in wait_event_idle_timeout()
for up to 120 seconds.

For ENCLAVE_STOP and SLOT_FREE, msleep() sleeps in TASK_UNINTERRUPTIBLE
for up to 10 minutes instead of TASK_IDLE, inflating load average.  Using
schedule_timeout_killable() with a fatal signal check for non-free cmds
and schedule_timeout_idle() for slot-free ones would fix both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D7
